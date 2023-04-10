From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Mon, 10 Apr 2023 11:29:37 +0000
Message-ID: <209870.c1501714553@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1501714553
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also same-looking issue in `llvmPackages_rocm` but not in other llvmPackages versions that we build.  (I just confirmed that the PR doesn't fix it and reverting glibc upgrade doesn't fix it.  It sounds possible that this PR triggered them.)  Build links:
https://hydra.nixos.org/build/214886749
https://hydra.nixos.org/build/215014044
