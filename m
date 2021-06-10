From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-firmware: 1.2.1 -> 1.2.4
Date: Thu, 10 Jun 2021 09:24:15 +0000
Message-ID: <126413.c858462988@nixpkgs.nixlore.dev>
In-Reply-To: <126413@nixpkgs.nixlore.dev>
References: <126413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126413#issuecomment-858462988
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I'm at it, the detailed log says
```
[...]
configure:4376: checking whether aarch64-unknown-linux-gnu-gcc understands -c and -o together
configure:4399: aarch64-unknown-linux-gnu-gcc -c conftest.c -o conftest2.
configure:4402: $? = 0
configure:4399: aarch64-unknown-linux-gnu-gcc -c conftest.c -o conftest2.
configure:4402: $? = 0
configure:4414: result: yes

configure:4447: checking whether the C compiler works
configure:4469: aarch64-unknown-linux-gnu-gcc -g -O2   conftest.c  >&5
/nix/store/vlhkqnrml6gcl2f5yndgwpcqwxa177px-binutils-2.35.1/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/vlhkqnrml6gcl2f5yndgwpcqwxa177px-binutils-2.35.1/bin/ld: cannot find crti.o: No such file or directory
collect2: error: ld returned 1 exit status
configure:4473: $? = 1
configure:4513: result: no
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME "alsa-firmware"
| #define PACKAGE_TARNAME "alsa-firmware"
| #define PACKAGE_VERSION "1.2.4"
| #define PACKAGE_STRING "alsa-firmware 1.2.4"
| #define PACKAGE_BUGREPORT ""
| #define PACKAGE_URL ""
| /* end confdefs.h.  */
| 
| int
| main (void)
| {
| 
|   ;
|   return 0;
| }
configure:4518: error: in `/build/alsa-firmware-1.2.4':
configure:4520: error: C compiler cannot create executables
```
