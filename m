From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/testing: restrict arguments to makeTest
Date: Mon, 21 Mar 2022 21:36:05 +0000
Message-ID: <164660.rc831563604@nixpkgs.nixlore.dev>
In-Reply-To: <164660.patch.eb8b70c020e6@nixpkgs.nixlore.dev>
References: <164660@nixpkgs.nixlore.dev> <164660.patch.eb8b70c020e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164660#discussion_r831563604
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/without-nix.nix b/nixos/tests/without-nix.nix
> @@ -4,14 +4,23 @@ import ./make-test-python.nix ({ lib, ... }: {
> [...]
> +        # aliases, some deprecated
> +        nix_2_3 = throw "don't want to use pkgs.nix_2_3";
> +        nix_2_4 = throw "don't want to use pkgs.nix_2_4";
> +        nix_2_5 = throw "don't want to use pkgs.nix_2_5";
> +        nix_2_6 = throw "don't want to use pkgs.nix_2_6";
> +        nixFlakes = throw "don't want to use pkgs.nixFlakes";
> +        nixStable = throw "don't want to use pkgs.nixFlakes";
> +        nixUnstable = throw "don't want to use pkgs.nixFlakes";

Mismatch intentional?
