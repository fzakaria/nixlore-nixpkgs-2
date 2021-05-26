From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hobbes: unstable-2020-05-19 -> unstable-2021-04-28 with LLVM 11 support
Date: Wed, 26 May 2021 14:15:01 +0000
Message-ID: <124490.c848806315@nixpkgs.nixlore.dev>
In-Reply-To: <124490@nixpkgs.nixlore.dev>
References: <124490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124490#issuecomment-848806315
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124490` at 65e1dce6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hobbes

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/tools/hobbes/default.nix:4:3:
```
  |
4 |   name = "hobbes";
  |   ^
```
Near pkgs/development/tools/hobbes/default.nix:5:3:
```
  |
5 |   version = "unstable-2021-04-28";
  |   ^
```
