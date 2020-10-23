From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Fri, 23 Oct 2020 16:55:14 +0000
Message-ID: <90430.rc511015626@nixpkgs.nixlore.dev>
In-Reply-To: <90430.rc511014061@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.rc511014061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r511015626
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/byobu/default.nix b/pkgs/tools/misc/byobu/default.nix
> @@ -11,26 +16,51 @@ stdenv.mkDerivation rec {
> [...]
>  
> -    license = stdenv.lib.licenses.gpl3;
> +    license = licenses.gpl3;
>  
> -    platforms = stdenv.lib.platforms.unix;
> -    maintainers = [ stdenv.lib.maintainers.qknight ];
> +    platforms = platforms.unix;
> +    maintainers = [ maintainers.qknight maintainers.berbiche ];

:heavy_check_mark:
