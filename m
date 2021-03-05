From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: init at 0.3
Date: Fri, 05 Mar 2021 16:52:49 +0000
Message-ID: <114628.c791545751@nixpkgs.nixlore.dev>
In-Reply-To: <114628@nixpkgs.nixlore.dev>
References: <114628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114628#issuecomment-791545751
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arbitrary restriction?
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/is2rxh78zp4gm01g384dgcfbkjcj3qkp-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
patching script interpreter paths in build/
build/getcompile: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/gdb: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/actuallynice: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/realify.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/findtmp: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/bash"
build/bochs-scriptable: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/bochs-debugger: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/sanitycheck: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/ssh: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/getccversion: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/catcode: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/includeall: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/hello: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
build/htags: interpreter directive changed from "#!/bin/sh" to "/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/sh"
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j4 -l4 SHELL=/nix/store/l25gl3siwmq6gws4lqlyd1040xignvqw-bash-4.4-p23/bin/bash SHELL=/bin/sh AS=as CC=gcc GCC=gcc CXX=g++ LD=ld OBJCOPY=objcopy MKDIR=mkdir\ -p

ERROR

  Want Linux Build Environment

DETAILS

  Cosmopolitan builds binaries that run on all major platforms.
  You need to compile them on Linux, using any distro you like.
  Consider setting up Alpine, Debian, or Ubuntu in a VMWare VM.

/nix/store/z5lqvdfzr85n4lahnqm5z368r505hmys-stdenv-darwin/setup: line 1035: 12910 Terminated: 15          make ${makefile:+-f $makefile} "${flagsArray[@]}"
(END)
```
