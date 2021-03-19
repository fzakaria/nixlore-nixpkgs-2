From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uriparser: 0.9.4 -> 0.9.5
Date: Fri, 19 Mar 2021 16:47:19 +0000
Message-ID: <116939.c802968622@nixpkgs.nixlore.dev>
In-Reply-To: <116939@nixpkgs.nixlore.dev>
References: <116939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116939#issuecomment-802968622
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116939` at 0af4cf59 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- boca <https://gist.github.com/88012d1ab45042cbc1aeb34ae19a8633>
- freac <https://gist.github.com/632d0b07db41217e6574c8711b09d1be>
- libkml <https://gist.github.com/ca8c48d1ee7ccaaeab41ace53f22839f>
- uriparser <https://gist.github.com/446b2725d5c0520a4326843f636f2bb9>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/uriparser/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, fetchpatch, cmake, gtest }:
  |                          ^
```
