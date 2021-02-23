From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex: unstable-2020-06-19 -> unstable-2020-10-09
Date: Tue, 23 Feb 2021 01:29:12 +0000
Message-ID: <97657.rc580710013@nixpkgs.nixlore.dev>
In-Reply-To: <97657.rc531308895@nixpkgs.nixlore.dev>
References: <97657@nixpkgs.nixlore.dev> <97657.rc531308895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97657#discussion_r580710013
X-GitHub-Login: SuperSandro2000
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

Any of the 3 PRs and issues that is about this which I will not find because github search is not great. This is basically jtojnar suggestion to not introduce new packages to repology and keep nix env working.
