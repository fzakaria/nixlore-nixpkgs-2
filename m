From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex: unstable-2020-06-19 -> unstable-2020-10-09
Date: Mon, 22 Feb 2021 17:59:19 +0000
Message-ID: <97657.rc580463385@nixpkgs.nixlore.dev>
In-Reply-To: <97657.rc531308895@nixpkgs.nixlore.dev>
References: <97657@nixpkgs.nixlore.dev> <97657.rc531308895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97657#discussion_r580463385
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sm64ex/default.nix b/pkgs/games/sm64ex/default.nix
> @@ -25,14 +25,14 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "sm64ex";
> -  version = "unstable-2020-06-19";
> +  pname = "sm64ex-unstable";
> +  version = "2020-10-09";

What are you basing this off of? I cannot seem to find any documentation backing that up.
