From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] superTuxKart: Build on Darwin
Date: Sun, 16 May 2021 21:06:32 +0000
Message-ID: <123289.c841877675@nixpkgs.nixlore.dev>
In-Reply-To: <123289@nixpkgs.nixlore.dev>
References: <123289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123289#issuecomment-841877675
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123289` at f2a29c1e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- angelscript
- superTuxKart
- wiiuse

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/interpreters/angelscript/default.nix:14:14:
```
   |
14 |   inherit (s) name version;
   |              ^
```
Near pkgs/development/interpreters/angelscript/default.nix:14:14:
```
   |
14 |   inherit (s) name version;
   |              ^
```
--------

Result of `nixpkgs-review pr 123289` at f2a29c1e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- angelscript
- superTuxKart
- wiiuse

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/interpreters/angelscript/default.nix:14:14:
```
   |
14 |   inherit (s) name version;
   |              ^
```
Near pkgs/development/interpreters/angelscript/default.nix:14:14:
```
   |
14 |   inherit (s) name version;
   |              ^
```
