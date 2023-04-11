From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 11 Apr 2023 12:56:50 +0000
Message-ID: <209870.c1503288721@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1503288721
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, technically it's possible to resurrect the old cc-wrapper and use it only to build these special cases that are broken.  But such an approach won't be nice, obviously.

I just succeeded with `llvmPackages_rocm.clang` this way, as an experiment in https://github.com/vcunat/nixpkgs/commit/14fd6d2aaaec82.
