From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill: 0.2.1 -> 0.2.4
Date: Wed, 25 Aug 2021 06:31:56 +0000
Message-ID: <135552.c905223212@nixpkgs.nixlore.dev>
In-Reply-To: <135552@nixpkgs.nixlore.dev>
References: <135552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135552#issuecomment-905223212
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135552` at 983577f6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- quill

  1 suggestion:

- warning: unused-argument

Unused argument: `which`.
Near pkgs/tools/security/quill/default.nix:1:98:
```
  |
1 | { lib, stdenv, rustPlatform, fetchFromGitHub, openssl, Security, libiconv, pkg-config, protobuf, which, buildPackages }:
  |                                                                                                  ^
```
