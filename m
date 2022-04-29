From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrzsz: support cross compile
Date: Fri, 29 Apr 2022 07:48:47 +0000
Message-ID: <170852.c1112978052@nixpkgs.nixlore.dev>
In-Reply-To: <170852@nixpkgs.nixlore.dev>
References: <170852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170852#issuecomment-1112978052
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> diff --git a/pkgs/tools/misc/lrzsz/default.nix b/pkgs/tools/misc/lrzsz/default.nix
> index e4b5e71a256..c2faf46b8b2 100644
> --- a/pkgs/tools/misc/lrzsz/default.nix
> +++ b/pkgs/tools/misc/lrzsz/default.nix
> @@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
>    ];
> 
>    nativeBuildInputs = [ gettext ];
> +  makeFlags = [ "AR:=$(AR)" ];
> 
>    hardeningDisable = [ "format" ];
> ```

That's better. Thanks! Switched to this.
