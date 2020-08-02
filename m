From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcxtools: 6.0.3 -> 6.1.0
Date: Sun, 02 Aug 2020 06:07:59 +0000
Message-ID: <94504.c667633666@nixpkgs.nixlore.dev>
In-Reply-To: <94504@nixpkgs.nixlore.dev>
References: <94504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94504#issuecomment-667633666
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

segfaults for me:
```
$ gdb hcxpioff
GNU gdb (GDB) 9.2
Copyright (C) 2020 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<http://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from hcxpioff...
(No debugging symbols found in hcxpioff)
(gdb) r
Starting program: /nix/store/nf515ramrmsyajdfr3pp4qkk0hfrrys3-hcxdumptool-6.0.7/bin/hcxpioff

Program received signal SIGSEGV, Segmentation fault.
0x0000000000401598 in main ()
(gdb) bt
#0  0x0000000000401598 in main ()
```
