From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termbox: 1.1.2 -> 1.1.3
Date: Tue, 06 Oct 2020 20:30:22 +0000
Message-ID: <99581.rc500577084@nixpkgs.nixlore.dev>
In-Reply-To: <99581.patch.da20a164c5af@nixpkgs.nixlore.dev>
References: <99581@nixpkgs.nixlore.dev> <99581.patch.da20a164c5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99581#discussion_r500577084
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/termbox/default.nix b/pkgs/development/libraries/termbox/default.nix
> @@ -1,31 +1,22 @@
> -{ stdenv, fetchFromGitHub, python3, wafHook, fetchpatch }:
> +{ stdenv, fetchFromGitHub, fetchpatch }:

`fetchpatch` shouldn't be needed anymore
