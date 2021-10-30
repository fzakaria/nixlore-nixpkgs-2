From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victor-mono: 1.4.1 -> 1.5.0
Date: Sat, 30 Oct 2021 14:14:07 +0000
Message-ID: <143829.rc739658748@nixpkgs.nixlore.dev>
In-Reply-To: <143829.patch.e33e6a064d36@nixpkgs.nixlore.dev>
References: <143829@nixpkgs.nixlore.dev> <143829.patch.e33e6a064d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143829#discussion_r739658748
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
> @@ -17,23 +13,21 @@ in fetchFromGitHub rec {
> [...]
> -  sha256 = "1g3jjrqd2fiw2hdifhff2fn20p5a0xfma3964f67ibdyri976zq5";
> +  sha256 = "1x3dnkq8awn5zniywap78qwp5nxmf14bq8snzsywk70ah0jmbawi";
>  
>    meta = with lib; {
>      description = "Free programming font with cursive italics and ligatures";
>      homepage = "https://rubjo.github.io/victor-mono";
> -    license = with licenses; [ mit ];
> +    license = licenses.ofl;

Nice catch!
