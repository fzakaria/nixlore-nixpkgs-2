From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gaphor: init at 2.6.5
Date: Mon, 01 Nov 2021 00:43:48 +0000
Message-ID: <142708.rc739901999@nixpkgs.nixlore.dev>
In-Reply-To: <142708.rc739656948@nixpkgs.nixlore.dev>
References: <142708@nixpkgs.nixlore.dev> <142708.rc739656948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142708#discussion_r739901999
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, wrapGAppsHook
> +, makeDesktopItem
> +, copyDesktopItems
> +}:
> +
> +let
> +  app_icon = fetchurl {
> +    url = "https://gaphor.org/images/gaphor.svg";

Done, copying the file to `$out/share/pixmaps`.
