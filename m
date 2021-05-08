From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xplr: 0.5.12 -> 0.7.1
Date: Sat, 08 May 2021 15:32:14 +0000
Message-ID: <122202.c835403830@nixpkgs.nixlore.dev>
In-Reply-To: <122202@nixpkgs.nixlore.dev>
References: <122202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122202#issuecomment-835403830
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122202` at 7154a15a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xplr

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/misc/xplr/default.nix:4:3:
```
  |
4 |   name = "xplr";
  |   ^
```
Near pkgs/applications/misc/xplr/default.nix:5:3:
```
  |
5 |   version = "0.7.1";
  |   ^
```
--------

Result of `nixpkgs-review pr 122202` at 7154a15a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xplr

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/misc/xplr/default.nix:4:3:
```
  |
4 |   name = "xplr";
  |   ^
```
Near pkgs/applications/misc/xplr/default.nix:5:3:
```
  |
5 |   version = "0.7.1";
  |   ^
```
