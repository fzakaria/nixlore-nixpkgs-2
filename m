From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-emoji: 2.028 -> 2.034
Date: Thu, 04 Nov 2021 11:53:38 +0000
Message-ID: <144298.rc742765230@nixpkgs.nixlore.dev>
In-Reply-To: <144298.rc742362872@nixpkgs.nixlore.dev>
References: <144298@nixpkgs.nixlore.dev> <144298.rc742362872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144298#discussion_r742765230
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -110,12 +110,12 @@ in
> [...]
>    noto-fonts-emoji = let
> -    version = "2.028";
> +    version = "2.034";
>      emojiPythonEnv =
>        python3.withPackages (p: with p; [ fonttools nototools ]);
>    in stdenv.mkDerivation {
>      pname = "noto-fonts-emoji";
> -    version = builtins.replaceStrings [ "_" ] [ "." ] version;

It doesn't really make a difference, so I'm just gonna leave it as is.
