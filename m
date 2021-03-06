From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitlbee-facebook: 1.2.1 -> 1.2.2
Date: Sat, 06 Mar 2021 20:05:10 +0000
Message-ID: <115285.c792043658@nixpkgs.nixlore.dev>
In-Reply-To: <115285@nixpkgs.nixlore.dev>
References: <115285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115285#issuecomment-792043658
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115285` at f9d44f6f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bitlbee-facebook <https://gist.github.com/79f4b438648eedf471e67aed02237fe4>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix:1:25:
```
  |
1 | { lib, fetchFromGitHub, fetchpatch, stdenv, bitlbee, autoconf, automake, libtool, pkg-config, json-glib }:
  |                         ^
```
--------

Result of `nixpkgs-review pr 115285` at f9d44f6f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bitlbee-facebook <https://gist.github.com/ef54babd16f8a1b93bb82fb8baab54e0>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix:1:25:
```
  |
1 | { lib, fetchFromGitHub, fetchpatch, stdenv, bitlbee, autoconf, automake, libtool, pkg-config, json-glib }:
  |                         ^
```
