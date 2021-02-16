From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinelerra: 2018-05-16 -> 2021-02-14
Date: Tue, 16 Feb 2021 02:09:39 +0000
Message-ID: <113249.c779536369@nixpkgs.nixlore.dev>
In-Reply-To: <113249@nixpkgs.nixlore.dev>
References: <113249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113249#issuecomment-779536369
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113249` at 53da1836 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cinelerra <https://gist.github.com/f38662e83ee309a01b691ddd064f2389>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/video/cinelerra/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, autoconf, automake, libtool
  |                                 ^
```
