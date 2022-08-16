From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evdi: 1.11.0 -> 1.12.0
Date: Tue, 16 Aug 2022 11:49:17 +0000
Message-ID: <186648.c1216528980@nixpkgs.nixlore.dev>
In-Reply-To: <186648@nixpkgs.nixlore.dev>
References: <186648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186648#issuecomment-1216528980
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still compiling this PR but somehow it already failed:
```
error: builder for '/nix/store/l8d9iw7hvqm6h41s7qxjqyxh7qniq6jr-displaylink-56.zip.drv' failed with exit code 1;
       last 10 log lines:
       > https://www.synaptics.com/products/displaylink-graphics/downloads/ubuntu-5.6
       >
       > Once you have downloaded the file, please use the following
       > commands and re-run the installation:
       >
       > mv $PWD/"DisplayLink USB Graphics Software for Ubuntu5.6-EXE.zip" $PWD/displaylink-56.zip
       > nix-prefetch-url file://$PWD/displaylink-56.zip
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/l8d9iw7hvqm6h41s7qxjqyxh7qniq6jr-displaylink-56.zip.drv'.
error: builder for '/nix/store/c4s7s2vqvasyvvd527ksgiaz91b2hc1b-linux-config-5.4.208.drv' failed with exit code 255;
       last 10 log lines:
       > warning: unused option: INET_TCP_DIAG
       > warning: unused option: INET_UDP_DIAG
       > warning: unused option: IO_STRICT_DEVMEM
       > error: unused option: REFCOUNT_FULL
       > warning: unused option: SECURITY_WRITABLE_HOOKS
       > warning: unused option: STRICT_DEVMEM
       > warning: unused option: XEN_SCRUB_PAGES
       > warning: unused option: XEN_SELFBALLOONING
       > warning: unused option: XEN_STUB
       > warning: unused option: XEN_TMEM
       For full logs, run 'nix log /nix/store/c4s7s2vqvasyvvd527ksgiaz91b2hc1b-linux-config-5.4.208.drv'.
error: 1 dependencies of derivation '/nix/store/fh7l3ns08np5yadhx9abfkmgk1zwig1c-linux-5.4.208.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zqb6f66a4vkgqq0pxbrlsjang59kkyr2-evdi-1.12.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vv46436ci8r8lnkkf565lgr9ybc7ng2w-displaylink-5.6.0-59.176.drv' failed to build
[1/19/22 built (2 failed), 63 copied (11037.1/11037.3 MiB), 3080.1 MiB DL] building linux-5.19 (buildPhase):   CC [M]  drivers/media/usb/pwc/pwc-misc.o
```
If I get a more verbose log after compilation I will report it here
