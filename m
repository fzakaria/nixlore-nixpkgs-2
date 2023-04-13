From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] More version flag exceptions for cc-wrapper.sh
Date: Thu, 13 Apr 2023 16:09:37 +0000
Message-ID: <225229.c1507231321@nixpkgs.nixlore.dev>
In-Reply-To: <225229@nixpkgs.nixlore.dev>
References: <225229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225229#issuecomment-1507231321
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs to target staging, check CONTRIBUTING.md for how to rebase

editorconfig check fails

i can't repro the failure

```
$ nix shell "nixpkgs#stdenv.cc" --command gcc --version
gcc (GCC) 12.2.0
Copyright (C) 2022 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

$ nix shell "nixpkgs#stdenv.cc" --command gcc -dumpversion
12.2.0
```
