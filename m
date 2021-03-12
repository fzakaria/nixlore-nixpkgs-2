From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texworks: 0.6.5 -> 0.6.6
Date: Fri, 12 Mar 2021 21:09:09 +0000
Message-ID: <116097.c797756791@nixpkgs.nixlore.dev>
In-Reply-To: <116097@nixpkgs.nixlore.dev>
References: <116097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116097#issuecomment-797756791
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116097` at d79c7dec run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- texworks <https://gist.github.com/6ac15f8b53027fa3a0a39a5f80c1601f>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/editors/texworks/default.nix:1:39:
```
  |
1 | { mkDerivation, lib, fetchFromGitHub, fetchpatch, cmake, pkg-config
  |                                       ^
```
