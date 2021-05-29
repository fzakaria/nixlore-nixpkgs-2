From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.12.0 -> 1.12.1
Date: Sat, 29 May 2021 03:53:49 +0000
Message-ID: <124843.c850763806@nixpkgs.nixlore.dev>
In-Reply-To: <124843@nixpkgs.nixlore.dev>
References: <124843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124843#issuecomment-850763806
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124843` at b2e72b75 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- elixir (elixir_1_12)
- elixir_ls

--------

Result of `nixpkgs-review pr 124843` at b2e72b75 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- elixir (elixir_1_12)
- elixir_ls
- mix2nix

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/interpreters/elixir/generic-builder.nix:28:3:
```
   |
28 |   name = "${baseName}-${version}";
   |   ^
```
Near pkgs/development/interpreters/elixir/generic-builder.nix:30:10:
```
   |
30 |   inherit src version debugInfo;
   |          ^
```
