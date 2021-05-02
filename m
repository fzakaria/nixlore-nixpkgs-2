From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine: fetchpatch to fix execution on wayland; some cleanup
Date: Sun, 02 May 2021 11:54:17 +0000
Message-ID: <121493.c830797726@nixpkgs.nixlore.dev>
In-Reply-To: <121493@nixpkgs.nixlore.dev>
References: <121493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121493#issuecomment-830797726
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121493` at b0e13961 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 121493` at b0e13961 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- clementine
