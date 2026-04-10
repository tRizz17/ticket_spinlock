CC=gcc
CCOPTS=-Wall -Wextra
LIBS=
MAKESKEL=../../../bin/makeskeleton

SRCS=$(wildcard *.c)
OBJS=$(SRCS:.c=.o)
TARGET=ticketlock

ZIPBASE=project-1
ZIP=$(ZIPBASE).zip

.PHONY: all clean pristine zip

all: ticketlock

$(TARGET): ticketlock.o
	$(CC) $(CCOPTS) -o $@ $^

%.o: %.c
	$(CC) $(CCOPTS) -c $<

ticketlock.o: ticketlock.c

ticketlock_skel.c: ticketlock.c
	$(MAKESKEL) $< $@
    
zip: ticketlock_skel.c
	rm -rf $(ZIPBASE)
	mkdir $(ZIPBASE)
	cp ticketlock_skel.c $(ZIPBASE)/rrsim.c
	zip -r $(ZIP) $(ZIPBASE)
	rm -rf $(ZIPBASE)

clean:
	rm -f $(OBJS) ticketlock_skel.c
	rm -rf $(ZIPBASE)

pristine: clean
	rm -f $(TARGET)

