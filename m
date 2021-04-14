From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-mermaid: init at 0.8.1
Date: Wed, 14 Apr 2021 03:53:41 +0000
Message-ID: <119386.c819209409@nixpkgs.nixlore.dev>
In-Reply-To: <119386@nixpkgs.nixlore.dev>
References: <119386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119386#issuecomment-819209409
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119386` at d4f8f9c3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mdbook-mermaid

  1 suggestion:

- warning: unused-argument

Unused argument: `darwin`.
Near pkgs/tools/text/mdbook-mermaid/default.nix:1:61:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform, CoreServices, darwin }:
  |                                                             ^
```
--------

Result of `nixpkgs-review pr 119386` at d4f8f9c3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mdbook-mermaid

  1 suggestion:

- warning: unused-argument

Unused argument: `darwin`.
Near pkgs/tools/text/mdbook-mermaid/default.nix:1:61:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform, CoreServices, darwin }:
  |                                                             ^
```
