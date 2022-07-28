From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Thu, 28 Jul 2022 06:20:34 +0000
Message-ID: <170215.c1197713853@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1197713853
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am still testing coreboot and heads on Talos II

Hey very cool.  The [user manual for Arctic Tern](https://wiki.raptorcs.com/w/index.php?title=File:Arctic_Tern_Users_Guide_Version_1.00.pdf) was posted a few hours ago.  As soon as I get one I will be writing a nix expression for the Talos II bootloader (hostboot/skiboot/skiroot/petitboot/kexec).

My KGPE-D16s and RK3399s are all corebooted; I (cross-)compile the entire SPI flash image (coreboot+kernel+initramfs) from a nix expression.  The main reason I haven't tried coreboot on my powerpc64le machines yet is how awkward it is to develop -- or even experiment with -- bootloaders without an Arctic Tern.

> if reproducible builds for firefox and others

Browsers are next on my list after `ring`, a package whose set of dependees is growing very rapidly (most cryptography in Python now needs it).
