From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octopus: 10.3 -> 10.5
Date: Mon, 12 Jul 2021 12:09:00 +0000
Message-ID: <130009.c878225716@nixpkgs.nixlore.dev>
In-Reply-To: <130009@nixpkgs.nixlore.dev>
References: <130009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130009#issuecomment-878225716
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130009` at 0a1167fd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- octopus

  1 suggestion:

- warning: unused-argument

Unused argument: `symlinkJoin`.
Near pkgs/applications/science/chemistry/octopus/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitLab, symlinkJoin, gfortran, perl, procps
  |                                 ^
```
