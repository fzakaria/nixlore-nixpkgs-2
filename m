From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viddy: init at 0.2.1
Date: Tue, 14 Sep 2021 15:39:31 +0000
Message-ID: <137833.c919271344@nixpkgs.nixlore.dev>
In-Reply-To: <137833@nixpkgs.nixlore.dev>
References: <137833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137833#issuecomment-919271344
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137833` at af66765d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- viddy

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/tools/misc/viddy/default.nix:9:3:
```
  |
9 |   name = pname;
  |   ^
```
Near pkgs/tools/misc/viddy/default.nix:10:10:
```
   |
10 |   inherit version;
   |          ^
```
--------

Result of `nixpkgs-review pr 137833` at 1d832192 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- viddy

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/tools/misc/viddy/default.nix:8:10:
```
  |
8 |   inherit name version;
  |          ^
```
Near pkgs/tools/misc/viddy/default.nix:8:10:
```
  |
8 |   inherit name version;
  |          ^
```
