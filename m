From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-emoji: 2.028 -> 2.034
Date: Thu, 04 Nov 2021 11:56:28 +0000
Message-ID: <144298.rc742767083@nixpkgs.nixlore.dev>
In-Reply-To: <144298.patch.748543bfd773@nixpkgs.nixlore.dev>
References: <144298@nixpkgs.nixlore.dev> <144298.patch.748543bfd773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144298#discussion_r742767083
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -110,12 +110,12 @@ in
> [...]
>        python3.withPackages (p: with p; [ fonttools nototools ]);
>    in stdenv.mkDerivation {
>      pname = "noto-fonts-emoji";
> -    version = builtins.replaceStrings [ "_" ] [ "." ] version;
> +    inherit version;
>  
>      src = fetchFromGitHub {
>        owner = "googlefonts";

The `sha256` hasn't changed
