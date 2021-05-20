From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.11.4 -> 1.12.0
Date: Thu, 20 May 2021 06:27:16 +0000
Message-ID: <123770.c844746183@nixpkgs.nixlore.dev>
In-Reply-To: <123770@nixpkgs.nixlore.dev>
References: <123770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123770#issuecomment-844746183
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123770` at 74e5ab5b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- elixir (elixir_1_11)
- elixir_ls
- mix2nix
- tests.trivial

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/interpreters/elixir/generic-builder.nix:19:5:
```
   |
19 |     name = "${baseName}-${version}";
   |     ^
```
Near pkgs/development/interpreters/elixir/generic-builder.nix:21:12:
```
   |
21 |     inherit src version;
   |            ^
```
--------

Result of `nixpkgs-review pr 123770` at 74e5ab5b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- elixir (elixir_1_11)
- elixir_ls
