From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nodePackages: patch node2nix for npm v7+ and switch to building package set with current nodejs
Date: Wed, 28 Sep 2022 14:27:23 +0000
Message-ID: <193337.rc982479996@nixpkgs.nixlore.dev>
In-Reply-To: <193337.patch.fa05093a4af4@nixpkgs.nixlore.dev>
References: <193337@nixpkgs.nixlore.dev> <193337.patch.fa05093a4af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193337#discussion_r982479996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/ldgallery/viewer/default.nix b/pkgs/tools/graphics/ldgallery/viewer/default.nix
> @@ -9,16 +9,13 @@ let
>    sourcePkg = fetchFromGitHub {
>      owner = "pacien";
>      repo = "ldgallery";
> -    rev = "v2.0";
> -    sha256 = "1a82wy6ns1434gdba2l04crvr5waf03y02bappcxqci2cfb1cznz";
> +    rev = "v2.1";

Shouldn't this be derived from ldgallery-compiler.version?
