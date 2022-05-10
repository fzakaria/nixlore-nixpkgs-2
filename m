From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroc-ice: 3.7.6 -> 3.7.7
Date: Tue, 10 May 2022 10:34:59 +0000
Message-ID: <172294.rc869082021@nixpkgs.nixlore.dev>
In-Reply-To: <172294.patch.0bc70ad43489@nixpkgs.nixlore.dev>
References: <172294@nixpkgs.nixlore.dev> <172294.patch.0bc70ad43489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172294#discussion_r869082021
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zeroc-ice/default.nix b/pkgs/development/libraries/zeroc-ice/default.nix
> @@ -95,9 +73,7 @@ in stdenv.mkDerivation rec {
>      homepage = "https://www.zeroc.com/ice.html";
>      description = "The internet communications engine";
>      license = licenses.gpl2Only;
> -    platforms = platforms.unix;
> +    platforms = platforms.linux;

I would leave `platforms.unix` here and mark macOS as broken instead.
