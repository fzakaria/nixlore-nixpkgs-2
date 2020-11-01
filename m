From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] retroarch: fix build on Darwin
Date: Sun, 01 Nov 2020 12:40:22 +0000
Message-ID: <102230.c720082213@nixpkgs.nixlore.dev>
In-Reply-To: <102230@nixpkgs.nixlore.dev>
References: <102230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102230#issuecomment-720082213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fbalpga2012
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/0x7l3c7qvvpiz32ryqal4vlfzywkkcck-fbalpha2012-fa97cd2
source root is fbalpha2012-fa97cd2
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j4 -l4 SHELL=/nix/store/8i9kyqfxhk2s9dzx32x0sgdk7kyx9wjc-bash-4.4-p23/bin/bash platform=osx ARCH=x86_64
/nix/store/8i9kyqfxhk2s9dzx32x0sgdk7kyx9wjc-bash-4.4-p23/bin/bash: git: command not found
[1msrc/burner/unzip.c:1182:24: [0m[0;1;35mwarning: [0m[1mincompatible pointer types assigning to 'const unsigned long *' from 'const z_crc_t *' (aka 'const unsigned int *') [-Wincompatible-pointer-types][0m
        s->pcrc_32_tab = get_crc_table();
[0;1;32m                       ^ ~~~~~~~~~~~~~~~
[0m[1msrc/burner/unzip.c:1254:46: [0m[0;1;35mwarning: [0m[1mequality comparison with extraneous parentheses [-Wparentheses-equality][0m
    if ((pfile_in_zip_read_info->read_buffer == NULL))
[0;1;32m         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
[0m[1msrc/burner/unzip.c:1254:46: [0m[0;1;30mnote: [0mremove extraneous parentheses around the comparison to silence this warning[0m
    if ((pfile_in_zip_read_info->read_buffer == NULL))
[0;1;32m        ~                                    ^      ~
[0m[1msrc/burner/unzip.c:1254:46: [0m[0;1;30mnote: [0muse '=' to turn this equality comparison into an assignment[0m
    if ((pfile_in_zip_read_info->read_buffer == NULL))
[0;1;32m                                             ^~
[0m[0;32m                                             =
[0m[1msrc/burn/snd/fm.c:2753:16: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                                logerror("YM2608-YM2610: ADPCM-A rom not mapped\n");
[0;1;32m                                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/fm.c:2757:17: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                                        logerror("YM2610: ADPCM-A end out of range: $%08x\n",adpcm[c].end);
[0;1;32m                                                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/fm.c:2757:70: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                                        logerror("YM2610: ADPCM-A end out of range: $%08x\n",adpcm[c].end);
[0;1;32m                                                                                                             ~~~~~~~~ ^~~
[0m[1msrc/burn/snd/fm.c:2762:17: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                                        logerror("YM2608-YM2610: ADPCM-A start out of range: $%08x\n",adpcm[c].start);
[0;1;32m                                                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/fm.c:2762:79: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                                        logerror("YM2608-YM2610: ADPCM-A start out of range: $%08x\n",adpcm[c].start);
[0;1;32m                                                                                                                      ~~~~~~~~ ^~~~~
[0m[1msrc/burn/snd/fm.c:3935:14: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                logerror("YM2608: write to DAC data (unimplemented) value=%02x\n",v);
[0;1;32m                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/fm.c:3935:71: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                logerror("YM2608: write to DAC data (unimplemented) value=%02x\n",v);
[0;1;32m                                                                                                  ^
[0m[1msrc/burn/snd/fm.c:3986:14: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                logerror("YM2608 A/D convertion is accessed but not implemented !\n");
[0;1;32m                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/fm.c:4072:16: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                LOG(LOG_WAR,(FM_MSG_YM2610B,num,0));
[0;1;32m                             ^~~~~~~~~~~~~~
[0m[1msrc/burn/snd/fm.c:4069:24: [0m[0;1;30mnote: [0mexpanded from macro 'FM_MSG_YM2610B'[0m
#define FM_MSG_YM2610B "YM2610-%d.CH%d is playing,Check whether the type of the chip is YM2610B\n"
[0;1;32m                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/fm.c:736:48: [0m[0;1;30mnote: [0mexpanded from macro 'LOG'[0m
#define LOG(n,x) if( (n)>=LOG_LEVEL ) logerror x
[0;1;32m                                               ^
[0m[1msrc/burn/snd/fm.c:4072:31: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                LOG(LOG_WAR,(FM_MSG_YM2610B,num,0));
[0;1;32m                                            ^~~
[0m[1msrc/burn/snd/fm.c:736:48: [0m[0;1;30mnote: [0mexpanded from macro 'LOG'[0m
#define LOG(n,x) if( (n)>=LOG_LEVEL ) logerror x
[0;1;32m                                               ^
[0m[1msrc/burn/snd/fm.c:4074:16: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                LOG(LOG_WAR,(FM_MSG_YM2610B,num,3));
[0;1;32m                             ^~~~~~~~~~~~~~
[0m[1msrc/burn/snd/fm.c:4069:24: [0m[0;1;30mnote: [0mexpanded from macro 'FM_MSG_YM2610B'[0m
#define FM_MSG_YM2610B "YM2610-%d.CH%d is playing,Check whether the type of the chip is YM2610B\n"
[0;1;32m                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/fm.c:736:48: [0m[0;1;30mnote: [0mexpanded from macro 'LOG'[0m
#define LOG(n,x) if( (n)>=LOG_LEVEL ) logerror x
[0;1;32m                                               ^
[0m[1msrc/burn/snd/fm.c:4074:31: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                LOG(LOG_WAR,(FM_MSG_YM2610B,num,3));
[0;1;32m                                            ^~~
[0m[1msrc/burn/snd/fm.c:736:48: [0m[0;1;30mnote: [0mexpanded from macro 'LOG'[0m
#define LOG(n,x) if( (n)>=LOG_LEVEL ) logerror x
[0;1;32m                                               ^
[0m[1msrc/burn/snd/fm.c:4074:35: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                LOG(LOG_WAR,(FM_MSG_YM2610B,num,3));
[0;1;32m                                                ^
[0m[1msrc/burn/snd/fm.c:736:48: [0m[0;1;30mnote: [0mexpanded from macro 'LOG'[0m
#define LOG(n,x) if( (n)>=LOG_LEVEL ) logerror x
[0;1;32m                                               ^
[0m[1msrc/burn/snd/fm.c:4636:14: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                logerror("YM2610: write to unknown deltat register %02x val=%02x\n",addr,v);
[0;1;32m                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/fm.c:4636:73: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                logerror("YM2610: write to unknown deltat register %02x val=%02x\n",addr,v);
[0;1;32m                                                                                                    ^~~~
[0m[1msrc/burn/snd/fm.c:4636:78: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                logerror("YM2610: write to unknown deltat register %02x val=%02x\n",addr,v);
[0;1;32m                                                                                                         ^
[0m[1msrc/burn/snd/fm.c:5100:16: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                LOG(LOG_WAR,("YM2612 #%d:A=%d read unmapped area\n",n,a));
[0;1;32m                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/fm.c:736:48: [0m[0;1;30mnote: [0mexpanded from macro 'LOG'[0m
#define LOG(n,x) if( (n)>=LOG_LEVEL ) logerror x
[0;1;32m                                               ^
[0m[1msrc/burn/snd/fm.c:5100:55: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                LOG(LOG_WAR,("YM2612 #%d:A=%d read unmapped area\n",n,a));
[0;1;32m                                                                    ^
[0m[1msrc/burn/snd/fm.c:736:48: [0m[0;1;30mnote: [0mexpanded from macro 'LOG'[0m
#define LOG(n,x) if( (n)>=LOG_LEVEL ) logerror x
[0;1;32m                                               ^
[0m[1msrc/burn/snd/fm.c:5100:57: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                LOG(LOG_WAR,("YM2612 #%d:A=%d read unmapped area\n",n,a));
[0;1;32m                                                                      ^
[0m[1msrc/burn/snd/fm.c:736:48: [0m[0;1;30mnote: [0mexpanded from macro 'LOG'[0m
#define LOG(n,x) if( (n)>=LOG_LEVEL ) logerror x
[0;1;32m                                               ^
[0m[1msrc/burn/snd/fmopl.c:1530:15: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                        logerror("Y8950: write unmapped KEYBOARD port\n");
[0;1;32m                                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/fmopl.c:1564:13: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                        logerror("FMOPL.C: DAC data register written, but not implemented reg=%02x val=%02x\n",r,v);
[0;1;32m                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/fmopl.c:1564:91: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                        logerror("FMOPL.C: DAC data register written, but not implemented reg=%02x val=%02x\n",r,v);
[0;1;32m                                                                                                               ^
[0m[1msrc/burn/snd/fmopl.c:1564:93: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                        logerror("FMOPL.C: DAC data register written, but not implemented reg=%02x val=%02x\n",r,v);
[0;1;32m                                                                                                                 ^
[0m[1msrc/burn/snd/fmopl.c:1581:13: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                        logerror("FMOPL.C: write to unknown register: %02x\n",r);
[0;1;32m                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/fmopl.c:1581:58: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                        logerror("FMOPL.C: write to unknown register: %02x\n",r);
[0;1;32m                                                                              ^
[0m[1msrc/burn/snd/fmopl.c:1948:14: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                logerror("Y8950: read unmapped KEYBOARD port\n");
[0;1;32m                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/fmopl.c:1969:14: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                logerror("Y8950:read unmapped I/O port\n");
[0;1;32m                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/fmopl.c:1975:13: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                        logerror("Y8950 A/D convertion is accessed but not implemented !\n");
[0;1;32m                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m2 warnings generated.
[1msrc/burn/snd/ym2151.c:1165:13: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                        logerror("YM2151 Write %02x to undocumented register #%02x\n",v,r);
[0;1;32m                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/ym2151.c:1165:66: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                        logerror("YM2151 Write %02x to undocumented register #%02x\n",v,r);
[0;1;32m                                                                                      ^
[0m[1msrc/burn/snd/ym2151.c:1165:68: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                        logerror("YM2151 Write %02x to undocumented register #%02x\n",v,r);
[0;1;32m                                                                                        ^
[0m[1msrc/burn/snd/ym2413.c:1615:15: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                        logerror("YM2413: Rhythm mode enable\n");
[0;1;32m                                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/ym2413.c:1677:15: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                        logerror("YM2413: Rhythm mode disable\n");
[0;1;32m                                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/ym2413.c:1751:14: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                logerror("chan=%i sus=%2x\n",chan,v&0x20);
[0;1;32m                                         ^~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/ym2413.c:1751:34: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                logerror("chan=%i sus=%2x\n",chan,v&0x20);
[0;1;32m                                                             ^~~~
[0m[1msrc/burn/snd/ym2413.c:1751:40: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                logerror("chan=%i sus=%2x\n",chan,v&0x20);
[0;1;32m                                                                  ~^~~~~
[0m3 warnings generated.
9 warnings generated.
[1msrc/burn/snd/ymdeltat.c:230:14: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                logerror("YM Delta-T ADPCM rom not mapped\n");
[0;1;32m                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/ymdeltat.c:238:15: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                        logerror("YM Delta-T ADPCM end out of range: $%08x\n", DELTAT->end);
[0;1;32m                                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/ymdeltat.c:238:69: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                        logerror("YM Delta-T ADPCM end out of range: $%08x\n", DELTAT->end);
[0;1;32m                                                                                               ~~~~~~  ^~~
[0m[1msrc/burn/snd/ymdeltat.c:243:15: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                        logerror("YM Delta-T ADPCM start out of range: $%08x\n", DELTAT->start);
[0;1;32m                                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/ymdeltat.c:243:71: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                                        logerror("YM Delta-T ADPCM start out of range: $%08x\n", DELTAT->start);
[0;1;32m                                                                                                 ~~~~~~  ^~~~~
[0m[1msrc/burn/snd/ymf278b.c:429:13: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                        logerror("YMF278B:  Port A write %02x, %02x\n", reg, data);
[0;1;32m                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/ymf278b.c:429:52: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                        logerror("YMF278B:  Port A write %02x, %02x\n", reg, data);
[0;1;32m                                                                        ^~~
[0m[1msrc/burn/snd/ymf278b.c:429:57: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
                        logerror("YMF278B:  Port A write %02x, %02x\n", reg, data);
[0;1;32m                                                                             ^~~~
[0m[1msrc/burn/snd/ymf278b.c:437:11: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
        logerror("YMF278B:  Port B write %02x, %02x\n", reg, data);
[0;1;32m                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1msrc/burn/snd/ymf278b.c:437:50: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
        logerror("YMF278B:  Port B write %02x, %02x\n", reg, data);
[0;1;32m                                                        ^~~
[0m[1msrc/burn/snd/ymf278b.c:437:55: [0m[0;1;35mwarning: [0m[1mexpression result unused [-Wunused-value][0m
        logerror("YMF278B:  Port B write %02x, %02x\n", reg, data);
[0;1;32m                                                             ^~~~
[0m5 warnings generated.
5 warnings generated.
6 warnings generated.
19 warnings generated.
[1msrc/burn/snd/dac.cpp:58:30: [0m[0;1;35mwarning: [0m[1munsequenced modification and access to 'lbuf' [-Wunsequenced][0m
                        *lbuf++ = *lbuf + lOut;
[0;1;32m                             ^     ~~~~
[0m[1msrc/burn/snd/dac.cpp:59:9: [0m[0;1;35mwarning: [0m[1munsequenced modification and access to 'rbuf' [-Wunsequenced][0m
                        *rbuf++ = *rbuf + rOut;
[0;1;32m                             ^     ~~~~
[0m[1msrc/burn/snd/dac.cpp:62:39: [0m[0;1;35mwarning: [0m[1munsequenced modification and access to 'lbuf' [-Wunsequenced][0m
                while (length--) *lbuf++ = *lbuf + lOut;
[0;1;32m                                      ^     ~~~~
[0m[1msrc/burn/snd/dac.cpp:64:39: [0m[0;1;35mwarning: [0m[1munsequenced modification and access to 'rbuf' [-Wunsequenced][0m
                while (length--) *rbuf++ = *rbuf + rOut;
[0;1;32m                                      ^     ~~~~
[0m4 warnings generated.
[1msrc/burn/snd/k054539.cpp:375:3: [0m[0;1;31merror: [0m[1mnon-constant-expression cannot be narrowed from type 'int' to 'INT16' (aka 'short') in initializer list [-Wc++11-narrowing][0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                ^~~~~~
[0m[1msrc/burn/snd/k054539.cpp:375:3: [0m[0;1;30mnote: [0minsert an explicit cast to silence this issue[0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                ^~~~~~
[0m[0;32m                static_cast<INT16>( )
[0m[1msrc/burn/snd/k054539.cpp:375:11: [0m[0;1;31merror: [0m[1mnon-constant-expression cannot be narrowed from type 'int' to 'INT16' (aka 'short') in initializer list [-Wc++11-narrowing][0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                        ^~~~~~
[0m[1msrc/burn/snd/k054539.cpp:375:11: [0m[0;1;30mnote: [0minsert an explicit cast to silence this issue[0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                        ^~~~~~
[0m[0;32m                        static_cast<INT16>( )
[0m[1msrc/burn/snd/k054539.cpp:375:19: [0m[0;1;31merror: [0m[1mnon-constant-expression cannot be narrowed from type 'int' to 'INT16' (aka 'short') in initializer list [-Wc++11-narrowing][0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                ^~~~~~
[0m[1msrc/burn/snd/k054539.cpp:375:19: [0m[0;1;30mnote: [0minsert an explicit cast to silence this issue[0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                ^~~~~~
[0m[0;32m                                static_cast<INT16>( )
[0m[1msrc/burn/snd/k054539.cpp:375:27: [0m[0;1;31merror: [0m[1mnon-constant-expression cannot be narrowed from type 'int' to 'INT16' (aka 'short') in initializer list [-Wc++11-narrowing][0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                        ^~~~~~
[0m[1msrc/burn/snd/k054539.cpp:375:27: [0m[0;1;30mnote: [0minsert an explicit cast to silence this issue[0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                        ^~~~~~
[0m[0;32m                                        static_cast<INT16>( )
[0m[1msrc/burn/snd/k054539.cpp:375:35: [0m[0;1;31merror: [0m[1mnon-constant-expression cannot be narrowed from type 'int' to 'INT16' (aka 'short') in initializer list [-Wc++11-narrowing][0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                                ^~~~~~
[0m[1msrc/burn/snd/k054539.cpp:375:35: [0m[0;1;30mnote: [0minsert an explicit cast to silence this issue[0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                                ^~~~~~
[0m[0;32m                                                static_cast<INT16>( )
[0m[1msrc/burn/snd/k054539.cpp:375:43: [0m[0;1;31merror: [0m[1mnon-constant-expression cannot be narrowed from type 'int' to 'INT16' (aka 'short') in initializer list [-Wc++11-narrowing][0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                                        ^~~~~
[0m[1msrc/burn/snd/k054539.cpp:375:43: [0m[0;1;30mnote: [0minsert an explicit cast to silence this issue[0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                                        ^~~~~
[0m[0;32m                                                        static_cast<INT16>( )
[0m[1msrc/burn/snd/k054539.cpp:375:50: [0m[0;1;31merror: [0m[1mnon-constant-expression cannot be narrowed from type 'int' to 'INT16' (aka 'short') in initializer list [-Wc++11-narrowing][0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                                               ^~~~~
[0m[1msrc/burn/snd/k054539.cpp:375:50: [0m[0;1;30mnote: [0minsert an explicit cast to silence this issue[0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                                               ^~~~~
[0m[0;32m                                                               static_cast<INT16>( )
[0m[1msrc/burn/snd/k054539.cpp:375:57: [0m[0;1;31merror: [0m[1mnon-constant-expression cannot be narrowed from type 'int' to 'INT16' (aka 'short') in initializer list [-Wc++11-narrowing][0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                                                      ^~~~~
[0m[1msrc/burn/snd/k054539.cpp:375:57: [0m[0;1;30mnote: [0minsert an explicit cast to silence this issue[0m
                -64<<8, -49<<8, -36<<8, -25<<8, -16<<8, -9<<8, -4<<8, -1<<8
[0;1;32m                                                                      ^~~~~
[0m[0;32m                                                                      static_cast<INT16>( )
[0m8 errors generated.
make: *** [makefile.libretro:800: src/burn/snd/k054539.o] Error 1
make: *** Waiting for unfinished jobs....
```
