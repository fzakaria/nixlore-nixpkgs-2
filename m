From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-key-confirmer: init at 0.1
Date: Thu, 23 Sep 2021 21:16:21 +0000
Message-ID: <139228.c926167779@nixpkgs.nixlore.dev>
In-Reply-To: <139228@nixpkgs.nixlore.dev>
References: <139228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139228#issuecomment-926167779
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139228` at 1eedbcaa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ssh-key-confirmer

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/tools/networking/ssh-key-confirmer/default.nix:4:3:
```
  |
4 |   name = "ssh-key-confirmer";
  |   ^
```
Near pkgs/tools/networking/ssh-key-confirmer/default.nix:5:3:
```
  |
5 |   version = "0.1";
  |   ^
```
--------

Result of `nixpkgs-review pr 139228` at 1eedbcaa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ssh-key-confirmer

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/tools/networking/ssh-key-confirmer/default.nix:4:3:
```
  |
4 |   name = "ssh-key-confirmer";
  |   ^
```
Near pkgs/tools/networking/ssh-key-confirmer/default.nix:5:3:
```
  |
5 |   version = "0.1";
  |   ^
```
