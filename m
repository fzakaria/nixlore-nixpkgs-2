From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viewnior: 1.6 -> 1.7 & change upstream
Date: Wed, 26 Aug 2020 16:43:00 +0000
Message-ID: <96319.rc477440587@nixpkgs.nixlore.dev>
In-Reply-To: <96319.patch.c565facd9d68@nixpkgs.nixlore.dev>
References: <96319@nixpkgs.nixlore.dev> <96319.patch.c565facd9d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96319#discussion_r477440587
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/viewnior/default.nix b/pkgs/applications/graphics/viewnior/default.nix
> @@ -37,3 +43,5 @@ stdenv.mkDerivation rec {
>      platforms = stdenv.lib.platforms.gnu ++ stdenv.lib.platforms.linux;
>    };
>  }
> +
> +

please dont add the new lines
```suggestion
```
