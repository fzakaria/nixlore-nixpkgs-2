From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaput-cli: init at 1.1.1
Date: Sun, 21 Mar 2021 16:29:48 +0000
Message-ID: <117110.rc598304394@nixpkgs.nixlore.dev>
In-Reply-To: <117110.r617037957@nixpkgs.nixlore.dev>
References: <117110@nixpkgs.nixlore.dev> <117110.r617037957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117110#discussion_r598304394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/kaput-cli/default.nix b/pkgs/tools/networking/kaput-cli/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, mkYarnPackage, fetchFromGitHub }:
> +
> +mkYarnPackage rec {

This should be probably converted to be in nodePackages.
