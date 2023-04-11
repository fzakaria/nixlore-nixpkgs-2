From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 11 Apr 2023 16:58:23 +0000
Message-ID: <209870.c1503776634@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1503776634
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just succeeded with `llvmPackages_rocm.clang` this way, as an experiment in [vcunat@14fd6d2aaaec82](https://github.com/vcunat/nixpkgs/commit/14fd6d2aaaec82).

If you can hold off a bit before merging that I'm trying the same `NIX_CFLAGS_COMPILE="-v"`-and-diff trick I used in #225220 to try to find the minimal change that fixes it, instead of a wholesale revert.  But it will be an hour or two before the builds complete.
