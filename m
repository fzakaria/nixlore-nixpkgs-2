From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kdenlive Bug reporting instructions don't work
Date: Tue, 11 Aug 2020 23:08:06 +0000
Message-ID: <95027.c672343478@nixpkgs.nixlore.dev>
In-Reply-To: <95027@nixpkgs.nixlore.dev>
References: <95027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95027#issuecomment-672343478
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien it seems enabled by default, so yes. https://nixos.org/nixos/options.html#coredump

but it don't work in this case, probably because of https://github.com/NixOS/nixpkgs/issues/95027#issuecomment-671243696
```
[davidak@gaming:~]$ sudo coredumpctl gdb
[sudo] password for davidak: 
Sorry, try again.
[sudo] password for davidak: 
           PID: 26768 (..kdenlive-wrap)
           UID: 1000 (davidak)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Wed 2020-08-12 00:59:17 CEST (1min 16s ago)
  Command Line: /nix/store/zvwwwha90gsrbpkcha32wrh105i52l3y-kdenlive-20.04.3/bin/.kdenlive-wrapped /home/davidak/Projekte/Linux Tech Tips/Linux Tech Tips-3000.kdenlive
    Executable: /nix/store/zvwwwha90gsrbpkcha32wrh105i52l3y-kdenlive-20.04.3/bin/..kdenlive-wrapped-wrapped
 Control Group: /user.slice/user-1000.slice/session-2.scope
          Unit: session-2.scope
         Slice: user-1000.slice
       Session: 2
     Owner UID: 1000 (davidak)
       Boot ID: aa93bd0a6a2c4bfdb549e38821b1642e
    Machine ID: 7adea793c51646eb9781f0a4f62322d6
      Hostname: gaming
       Storage: /var/lib/systemd/coredump/core.\x2e\x2ekdenlive-wrap.1000.aa93bd0a6a2c4bfdb549e38821b1642e.26768.1597186757000000000000.lz4 (truncated)
       Message: Process 26768 (..kdenlive-wrap) of user 1000 dumped core.

GNU gdb (GDB) 8.3.1
Copyright (C) 2019 Free Software Foundation, Inc.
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
Reading symbols from /nix/store/zvwwwha90gsrbpkcha32wrh105i52l3y-kdenlive-20.04.3/bin/..kdenlive-wrapped-wrapped...
(No debugging symbols found in /nix/store/zvwwwha90gsrbpkcha32wrh105i52l3y-kdenlive-20.04.3/bin/..kdenlive-wrapped-wrapped)
BFD: warning: /var/tmp/coredump-Ppmyap is truncated: expected core file size >= 4114690048, found: 2147483648

warning: core file may not match specified executable file.
[New LWP 26768]
[New LWP 26773]
[New LWP 26796]
[New LWP 26782]
[New LWP 26785]
[New LWP 26789]
[New LWP 26807]
[New LWP 27361]
[New LWP 26823]
[New LWP 26775]
[New LWP 27362]
[New LWP 27377]
[New LWP 27394]
[New LWP 26770]
[New LWP 26784]
[New LWP 26788]
[New LWP 26780]
[New LWP 26791]
[New LWP 26816]
[New LWP 27392]
[New LWP 27379]
[New LWP 27400]
[New LWP 26817]
[New LWP 27414]
[New LWP 27385]
[New LWP 26790]
[New LWP 26792]
[New LWP 26799]
[New LWP 27404]
[New LWP 26827]
[New LWP 27393]
[New LWP 27411]
[New LWP 26774]
[New LWP 27410]
[New LWP 26821]
[New LWP 27409]
[New LWP 26793]
[New LWP 27408]
[New LWP 27398]
[New LWP 26786]
[New LWP 26801]
[New LWP 26809]
[New LWP 26824]
[New LWP 26794]
[New LWP 27417]
[New LWP 26806]
[New LWP 26795]
[New LWP 27413]
[New LWP 26818]
[New LWP 26798]
[New LWP 26797]
[New LWP 26810]
[New LWP 27295]
[New LWP 26811]
[New LWP 27368]
[New LWP 26813]
[New LWP 27296]
[New LWP 26812]
[New LWP 27402]
[New LWP 27397]
[New LWP 27297]
[New LWP 26820]
[New LWP 27405]
[New LWP 27401]
[New LWP 27298]
[New LWP 26779]
[New LWP 27318]
[New LWP 27406]
[New LWP 27299]
[New LWP 27381]
[New LWP 27300]
[New LWP 27388]
[New LWP 27301]
[New LWP 27389]
[New LWP 27302]
[New LWP 27391]
[New LWP 27303]
[New LWP 27412]
[New LWP 27304]
[New LWP 27415]
[New LWP 27305]
[New LWP 27306]
[New LWP 27307]
[New LWP 27308]
[New LWP 27309]
[New LWP 27310]
[New LWP 27311]
[New LWP 27312]
[New LWP 27313]
[New LWP 27314]
[New LWP 27315]
[New LWP 27316]
[New LWP 27317]
[New LWP 27319]
[New LWP 27320]
[New LWP 27321]
[New LWP 27322]
[New LWP 26771]
[New LWP 27323]
[New LWP 27324]
[New LWP 26772]
[New LWP 27325]
[New LWP 26776]
[New LWP 27326]
[New LWP 26777]
[New LWP 27350]
[New LWP 26778]
[New LWP 27351]
[New LWP 26781]
[New LWP 27360]
[New LWP 26783]
[New LWP 27382]
[New LWP 26787]
[New LWP 27383]
[New LWP 26804]
[New LWP 27386]
[New LWP 26808]
[New LWP 26819]
[New LWP 26822]
[New LWP 26828]
[New LWP 27327]
[New LWP 27328]
[New LWP 27329]
[New LWP 27330]
[New LWP 27331]
[New LWP 27332]
[New LWP 27333]
[New LWP 27334]
[New LWP 27335]
[New LWP 27336]
[New LWP 27337]
[New LWP 27338]
[New LWP 27339]
[New LWP 27340]
[New LWP 27341]
[New LWP 27342]
[New LWP 27343]
[New LWP 27344]
[New LWP 27345]
[New LWP 27346]
[New LWP 27347]
[New LWP 27348]
[New LWP 27349]
[New LWP 27352]
[New LWP 27353]
[New LWP 27354]
[New LWP 27355]
[New LWP 27356]
[New LWP 27357]
[New LWP 27358]
[New LWP 27359]
[New LWP 27363]
[New LWP 27364]
[New LWP 27365]
[New LWP 27366]
[New LWP 27367]
[New LWP 27369]
[New LWP 27370]
[New LWP 27371]
[New LWP 27372]
[New LWP 27373]
[New LWP 27374]
[New LWP 27380]
[New LWP 27384]
[New LWP 27387]
[New LWP 27399]
[New LWP 27407]
[New LWP 27390]
[New LWP 27403]
Cannot access memory at address 0x7f8d3c5a2108
Cannot access memory at address 0x7f8d3c5a2100
Failed to read a valid object file image from memory.
Core was generated by `/nix/store/zvwwwha90gsrbpkcha32wrh105i52l3y-kdenlive-20.04.3/bin/.kdenlive-wrap'.
Program terminated with signal SIGSEGV, Segmentation fault.
#0  0x00000000005819c0 in TreeItem::parentItem() const ()
[Current thread is 1 (LWP 26768)]
(gdb) 
```
this is how it should look like https://bugs.kde.org/show_bug.cgi?id=425175#c4
the problem was actually fixed in 1 day. very impressive
