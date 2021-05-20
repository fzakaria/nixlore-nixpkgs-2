From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir_1_12: init
Date: Thu, 20 May 2021 08:52:00 +0000
Message-ID: <123774.c844877133@nixpkgs.nixlore.dev>
In-Reply-To: <123774@nixpkgs.nixlore.dev>
References: <123774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123774#issuecomment-844877133
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123774` at 4f4c6508 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- elixir_1_12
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
