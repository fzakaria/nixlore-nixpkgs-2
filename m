From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] stdenv: add pure Linux stdenv support for powerpc64le and sparc64
Date: Mon, 15 Nov 2021 10:44:23 +0000
Message-ID: <141448.rc749202807@nixpkgs.nixlore.dev>
In-Reply-To: <141448.patch.c303c8975417@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev> <141448.patch.c303c8975417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448#discussion_r749202807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/scratch/stage1.nix b/pkgs/stdenv/linux/scratch/stage1.nix
> @@ -0,0 +1,18 @@
> +# Stage 1 is to cross-compile seeds.

This and the 3 files below are very similar. Could we combine them?
