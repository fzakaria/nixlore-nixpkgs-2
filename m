From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-posthocs: init at 0.7.0
Date: Thu, 21 Sep 2023 08:13:14 +0000
Message-ID: <256345.rc1332657472@nixpkgs.nixlore.dev>
In-Reply-To: <256345.rc1332634308@nixpkgs.nixlore.dev>
References: <256345@nixpkgs.nixlore.dev> <256345.rc1332634308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256345#discussion_r1332657472
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/seaborn-data/default.nix b/pkgs/tools/misc/seaborn-data/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, newScope, fetchFromGitHub, unzip, stdenvNoCC }:
> +let
> +  base = {
> +    version = "unstable-2023-09-16";

Oh it definitely makes more sense, thank you! Fixed!
