From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orchis-theme: 2022-10-19 -> 2023-02-26
Date: Sat, 14 Jan 2023 17:34:43 +0000
Message-ID: <210734.rc1070355099@nixpkgs.nixlore.dev>
In-Reply-To: <210734.rc1070354666@nixpkgs.nixlore.dev>
References: <210734@nixpkgs.nixlore.dev> <210734.rc1070354666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210734#discussion_r1070355099
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/orchis-theme/default.nix b/pkgs/data/themes/orchis-theme/default.nix
> @@ -6,29 +6,33 @@
> [...]
>  }:
> 
>  let
> -  validTweaks = [ "solid" "compact" "black" "primary" ];
> -  unknownTweaks = lib.subtractLists validTweaks tweaks;
> +  pname = "orchis-theme";
> +
> +  validTweaks = [ "solid" "compact" "black" "primary" "macos" "submenu" "nord|dracula" ];

You're right. I was distracted and didn't check the list when I copied it over from the tweaks comment.
