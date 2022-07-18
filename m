From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 5.3.0 -> 5.4.0
Date: Mon, 18 Jul 2022 08:13:44 +0000
Message-ID: <181566.c1186900013@nixpkgs.nixlore.dev>
In-Reply-To: <181566@nixpkgs.nixlore.dev>
References: <181566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181566#issuecomment-1186900013
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ajs124 seems to work for me - what error are you seeing?
```
kBuild: Compiling RuntimeBldProg - /build/VirtualBox-6.1.34/src/VBox/Runtime/common/crypto/tsp-init.cpp
kBuild: Compiling RuntimeBldProg - /build/VirtualBox-6.1.34/src/VBox/Runtime/common/dbg/dbg.cpp
kBuild: Compiling RuntimeBldProg - /build/VirtualBox-6.1.34/src/VBox/Runtime/common/crypto/x509-file.cpp
kBuild: Compiling RuntimeBldProg - /build/VirtualBox-6.1.34/src/VBox/Runtime/common/crypto/tsp-sanity.cpp
kBuild: Compiling RuntimeBldProg - /build/VirtualBox-6.1.34/src/VBox/Runtime/common/dbg/dbgmodldr.cpp
kBuild: Compiling RuntimeBldProg - /build/VirtualBox-6.1.34/src/VBox/Runtime/common/dbg/dbgmodexports.cpp
The failing command:
$(QUIET)$(REDIRECT) -wo $@ -- $(SED) -f $< $(filter %.h,$^)
kmk: *** Deleting file '/build/VirtualBox-6.1.34/out/linux.amd64/release/obj/Runtime/errmsgdata.h'
kBuild: Generating /build/VirtualBox-6.1.34/out/linux.amd64/release/obj/Runtime/errmsgdata.h
kmk: *** [/build/VirtualBox-6.1.34/src/VBox/Runtime/Makefile.kmk:3685: /build/VirtualBox-6.1.34/out/linux.amd64/release/obj/Runtime/errmsgdata.h] Segmentation fault
kmk: *** Waiting for unfinished jobs....
kBuild: Compiling RuntimeBldProg - /build/VirtualBox-6.1.34/src/VBox/Runtime/common/dbg/dbgmodcontainer.cpp
kBuild: Compiling RuntimeBldProg - /build/VirtualBox-6.1.34/src/VBox/Runtime/common/dbg/dbgmoddeferred.cpp
kBuild: Compiling RuntimeBldProg - /build/VirtualBox-6.1.34/src/VBox/Runtime/common/dbg/dbgmodmapsym.cpp
kBuild: Compiling RuntimeBldProg - /build/VirtualBox-6.1.34/src/VBox/Runtime/common/err/errinfo-alloc.cpp
```
although I seem to remember that this might just be a hardened kernel issue with virtualbox.
if it builds fine for other on x86_64-linux, then disregard.
