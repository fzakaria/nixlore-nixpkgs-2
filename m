From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcr: enable on darwin
Date: Tue, 11 May 2021 07:31:40 +0000
Message-ID: <122530.rc629917041@nixpkgs.nixlore.dev>
In-Reply-To: <122530.rc629899823@nixpkgs.nixlore.dev>
References: <122530@nixpkgs.nixlore.dev> <122530.rc629899823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122530#discussion_r629917041
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gcr/default.nix b/pkgs/development/libraries/gcr/default.nix
> @@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    meta = with lib; {
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

Okay
