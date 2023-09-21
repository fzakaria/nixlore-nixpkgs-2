From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-posthocs: init at 0.7.0
Date: Thu, 21 Sep 2023 00:14:18 +0000
Message-ID: <256345.rc1332300609@nixpkgs.nixlore.dev>
In-Reply-To: <256345.patch.035c3a97c62e@nixpkgs.nixlore.dev>
References: <256345@nixpkgs.nixlore.dev> <256345.patch.035c3a97c62e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256345#discussion_r1332300609
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/seaborn-data/default.nix b/pkgs/tools/misc/seaborn-data/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, newScope, fetchFromGitHub, unzip, stdenvNoCC }:
> +let
> +  base = {
> +    version = "master";

I missed something there. Version shouldn't be master, it should be "unstable-20xx-xx-xx" where the xx are replaced with the date of the commit you are choosing so 2023-09-16 for example.
