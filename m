From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Misc changes
Date: Wed, 25 Jan 2023 13:16:57 +0000
Message-ID: <212123.rc1086628429@nixpkgs.nixlore.dev>
In-Reply-To: <212123.rc1085583625@nixpkgs.nixlore.dev>
References: <212123@nixpkgs.nixlore.dev> <212123.rc1085583625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212123#discussion_r1086628429
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/wallutils/default.nix b/pkgs/tools/graphics/wallutils/default.nix
> @@ -1,57 +1,70 @@
> [...]
>      description = "Utilities for handling monitors, resolutions, and (timed) wallpapers";
>      inherit (src.meta) homepage;
> -    license = licenses.bsd3;
> -    maintainers = with maintainers; [ ];
> -    platforms = platforms.linux;
> +    license = lib.licenses.bsd3;
> +    maintainers = [ lib.maintainers.AndersonTorres ];
> +    inherit (wayland.meta) platforms;

OK, I will break Apple again :)
