From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker: 0.15.3 -> 0.15.5
Date: Wed, 19 Oct 2022 01:45:53 +0000
Message-ID: <196616.rc998862564@nixpkgs.nixlore.dev>
In-Reply-To: <196616.patch.14b63e7daa38@nixpkgs.nixlore.dev>
References: <196616@nixpkgs.nixlore.dev> <196616.patch.14b63e7daa38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196616#discussion_r998862564
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
> @@ -1,8 +1,8 @@
>  { lib, fetchFromGitHub }:
>  let
> -  version = "0.15.3";
> -  srcSha256 = "sha256-HOOH3H2SXLcT2oW/xL80TO+ZSI+Haulnznpb4hlCQow=";
> -  yarnSha256 = "sha256-x9g0vSoexfknqLejgcNIigmkFnqYsmhcQNTOStcj68o=";
> +  version = "0.15.5";
> +  srcSha256 = "sha256-yaA2PKw4xuqd8vGXh/GhcJJHw4mJ1z97tWJTREE14ow=";
> +  yarnSha256 = "sha256-1jpb4gblmknl81f6iclqg8ba82ca931q38xpm0kzki8y5ayk9n67";

ofborg says this is not a valid SRI hash, are you generating this from [update.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/continuous-integration/woodpecker/update.sh)?
