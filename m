From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] idutils: fix by using latest gnulib
Date: Sun, 11 Jul 2021 09:24:43 +0000
Message-ID: <129904.rc667450979@nixpkgs.nixlore.dev>
In-Reply-To: <129904.patch.95172d9ebefc@nixpkgs.nixlore.dev>
References: <129904@nixpkgs.nixlore.dev> <129904.patch.95172d9ebefc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129904#discussion_r667450979
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/idutils/default.nix b/pkgs/tools/misc/idutils/default.nix
> @@ -48,8 +52,8 @@ stdenv.mkDerivation rec {
> [...]
>  
> -    maintainers = [ ];
> +    maintainers = with maintainers; [ gfrascadorio ];
>      platforms = lib.platforms.all;
> -    broken = true;
>    };
>  }
> +

Unwanted newline
