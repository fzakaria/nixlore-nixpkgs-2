From: "eldritch-cookie" <eldritch-cookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcs: 4.8.0 -> 5.15.0
Date: Fri, 01 Sep 2023 18:44:34 +0000
Message-ID: <252772.rc1313395308@nixpkgs.nixlore.dev>
In-Reply-To: <252772.rc1313133538@nixpkgs.nixlore.dev>
References: <252772@nixpkgs.nixlore.dev> <252772.rc1313133538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252772#discussion_r1313395308
X-GitHub-Login: eldritch-cookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gcs/default.nix b/pkgs/games/gcs/default.nix
> @@ -1,78 +1,65 @@
> [...]
> +  nativeBuildInputs = [pkg-config];
> +  buildInputs = [
> +    xorg.libX11
> +    xorg.libXcursor
> +    xorg.libXrandr
> +    xorg.libXinerama
> +    xorg.libXi
> +    xorg.libXxf86vm

> 
would this change work? wouldn't it be necessary to add a with xorg; to the top or is github not showing you adding a with xorg; line
