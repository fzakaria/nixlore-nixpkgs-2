From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docopts: init at 0.6.3-rc2
Date: Sun, 20 Dec 2020 13:35:18 +0000
Message-ID: <106917.rc546378038@nixpkgs.nixlore.dev>
In-Reply-To: <106917.patch.b5d9be6aa2cc@nixpkgs.nixlore.dev>
References: <106917@nixpkgs.nixlore.dev> <106917.patch.b5d9be6aa2cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106917#discussion_r546378038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/docopts/default.nix b/pkgs/development/tools/misc/docopts/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {

Did you try using buildGoModule? It does not require the deps.nix and is preferred.
