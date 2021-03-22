From: "vrinek" <vrinek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaput-cli: init at 1.1.1
Date: Mon, 22 Mar 2021 21:12:09 +0000
Message-ID: <117110.rc599078333@nixpkgs.nixlore.dev>
In-Reply-To: <117110.rc598304394@nixpkgs.nixlore.dev>
References: <117110@nixpkgs.nixlore.dev> <117110.rc598304394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117110#discussion_r599078333
X-GitHub-Login: vrinek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/kaput-cli/default.nix b/pkgs/tools/networking/kaput-cli/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, mkYarnPackage, fetchFromGitHub }:
> +
> +mkYarnPackage rec {

I am having a hard time tracking down some sort of guide to get this done. I checked https://nixos.org/manual/nixpkgs/stable/#node.js which pointed me to https://github.com/svanderburg/node2nix, but I cannot find any explicit information on how to prepare a `default.nix` for nixpkgs.

I've also tried reading through some existing packages that make use of `nodePackages` but could not figure things out.

Do you have anything to suggest?
Is `mkYarnPackage` a total no-go?
