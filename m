From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecl: fix nativeBuildInputs
Date: Wed, 15 Sep 2021 08:22:30 +0000
Message-ID: <137948.c919806446@nixpkgs.nixlore.dev>
In-Reply-To: <137948@nixpkgs.nixlore.dev>
References: <137948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137948#issuecomment-919806446
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137948` at 13af44ba run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- ecl
- eql
- maxima-ecl

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/compilers/ecl/default.nix:31:14:
```
   |
31 |   inherit (s) name version;
   |              ^
```
Near pkgs/development/compilers/ecl/default.nix:31:14:
```
   |
31 |   inherit (s) name version;
   |              ^
```
--------

Result of `nixpkgs-review pr 137948` at 13af44ba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- sage
- sageWithDoc

  3 packages built successfully:

- ecl
- eql
- maxima-ecl

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/compilers/ecl/default.nix:31:14:
```
   |
31 |   inherit (s) name version;
   |              ^
```
Near pkgs/development/compilers/ecl/default.nix:31:14:
```
   |
31 |   inherit (s) name version;
   |              ^
```
