From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler: new package
Date: Sat, 25 Jun 2022 19:13:37 +0000
Message-ID: <178813.c1166346529@nixpkgs.nixlore.dev>
In-Reply-To: <178813@nixpkgs.nixlore.dev>
References: <178813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178813#issuecomment-1166346529
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails for me with:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/6vmrchkxpplp2ds8400awb5kgayf18zj-jprofiler_linux_13_0_2.tar.gz
source root is jprofiler13.0.2
setting SOURCE_DATE_EPOCH to timestamp 1651651540 of file jprofiler13.0.2/release
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
no Makefile, doing nothing
@nix { "action": "setPhase", "phase": "installPhase" }
installing

Builder called die: Cannot wrap '/nix/store/yw0zrz2dvnns45syh66n02bzzagjx6vz-jprofiler-13.0.2/bin/agent.jar' because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/q12qdr07fhpgl0n2zd4js56brbydk1s4-hook/nix-support/setup-hook
207 wrapProgramShell /nix/store/q12qdr07fhpgl0n2zd4js56brbydk1s4-hook/nix-support/setup-hook
202 wrapProgram /nix/store/q12qdr07fhpgl0n2zd4js56brbydk1s4-hook/nix-support/setup-hook
1393 genericBuild /nix/store/n4rm9iyf5prbgxzjhv8gsxmxcxprga9x-stdenv-linux/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
```
