From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] kns: init @ 86502949c31432bd95895cfb26d1c5893c533d5c
Date: Thu, 17 Aug 2023 20:29:37 +0000
Message-ID: <193995.rc1297707748@nixpkgs.nixlore.dev>
In-Reply-To: <193995.rc1277789111@nixpkgs.nixlore.dev>
References: <193995@nixpkgs.nixlore.dev> <193995.rc1277789111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193995#discussion_r1297707748
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kns/default.nix b/pkgs/applications/networking/cluster/kns/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenvNoCC, lib, fetchFromGitHub, fzf, kubectl }:
> +
> +stdenvNoCC.mkDerivation rec {

Bingo ! :)
