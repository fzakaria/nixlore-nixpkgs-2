From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-unstable: add missing perl deps
Date: Wed, 11 Aug 2021 10:27:10 +0000
Message-ID: <133482.c896705100@nixpkgs.nixlore.dev>
In-Reply-To: <133482@nixpkgs.nixlore.dev>
References: <133482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133482#issuecomment-896705100
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an example of the log of the stuff that fails
```
unpacking sources
unpacking source archive /nix/store/0l5dbkf9yh7l2xqqfr8w4yr6yssk61v6-Hash-SharedMem-0.005.tar.gz
source root is Hash-SharedMem-0.005
setting SOURCE_DATE_EPOCH to timestamp 1502477361 of file Hash-SharedMem-0.005/SIGNATURE
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
patching ./t/taint.t...
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
ld: unknown option: -mmacosx-version-min=10.12
Warning: ExtUtils::CBuilder not installed or no compiler detected
Proceeding with configuration, but compilation may fail during Build

Checking prerequisites...
  recommends:
    *  Devel::CallChecker is not installed

ERRORS/WARNINGS FOUND IN PREREQUISITES.  You may wish to install the versions
of the modules indicated above before proceeding with this installation

Run 'Build installdeps' to install missing prerequisites.

Created MYMETA.yml and MYMETA.json
Creating new 'Build' script for 'Hash-SharedMem' version '0.005'
Building Hash-SharedMem
probe system failed: can't compile innocuous program at ./lib/Hash/features.probe line 45.
```
