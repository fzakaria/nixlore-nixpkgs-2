From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloak: init at 0.2.0
Date: Fri, 24 Sep 2021 11:54:48 +0000
Message-ID: <139296.c926566546@nixpkgs.nixlore.dev>
In-Reply-To: <139296@nixpkgs.nixlore.dev>
References: <139296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139296#issuecomment-926566546
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139296` at e3f9796d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cloak

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/misc/cloak/default.nix:1:8:
```
  |
1 | { lib, stdenv, rustPlatform, fetchFromGitHub }:
  |        ^
```
--------

Result of `nixpkgs-review pr 139296` at 25c840ed run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cloak
