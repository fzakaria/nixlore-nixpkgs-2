From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: 3.5 -> 3.6-DEV2107
Date: Thu, 13 May 2021 16:54:04 +0000
Message-ID: <121373.rc631956672@nixpkgs.nixlore.dev>
In-Reply-To: <121373.rc628857474@nixpkgs.nixlore.dev>
References: <121373@nixpkgs.nixlore.dev> <121373.rc628857474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121373#discussion_r631956672
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/golden-cheetah/default.nix b/pkgs/applications/misc/golden-cheetah/default.nix
> @@ -73,6 +69,6 @@ in mkDerivation rec {
>      description = "Performance software for cyclists, runners and triathletes";
>      platforms = platforms.linux;
>      maintainers = [ ];
> -    license = licenses.gpl3;
> +    license = licenses.gpl2Only;

Feel free to make a separate PR for this.
