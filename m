From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: added support for translations
Date: Tue, 04 May 2021 12:20:09 +0000
Message-ID: <121682.c831898703@nixpkgs.nixlore.dev>
In-Reply-To: <121682@nixpkgs.nixlore.dev>
References: <121682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121682#issuecomment-831898703
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121682` at bb6b9a24 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- clementine
- clementineUnfree

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/audio/clementine/default.nix:1:39:
```
  |
1 | { lib, mkDerivation, fetchFromGitHub, fetchpatch, boost, cmake, chromaprint, gettext, gst_all_1, liblastfm
  |                                       ^
```
--------

Result of `nixpkgs-review pr 121682` at bb6b9a24 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- clementine
