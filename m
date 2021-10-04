From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restinio: init 0.6.13
Date: Mon, 04 Oct 2021 06:00:06 +0000
Message-ID: <140439.c933166284@nixpkgs.nixlore.dev>
In-Reply-To: <140439@nixpkgs.nixlore.dev>
References: <140439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140439#issuecomment-933166284
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 140439` at 9feca2cd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- restinio

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/libraries/restinio/default.nix:1:3:
```
  |
1 | { stdenv, lib, fetchzip }:
  |   ^
```
--------

Result of `nixpkgs-review pr 140439` at fc45c8a6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- restinio
