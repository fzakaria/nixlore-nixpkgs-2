From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jamesdsp: add PulseAudio support
Date: Thu, 21 Apr 2022 08:58:33 +0000
Message-ID: <163170.rc854950543@nixpkgs.nixlore.dev>
In-Reply-To: <163170.rc854939061@nixpkgs.nixlore.dev>
References: <163170@nixpkgs.nixlore.dev> <163170.rc854939061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163170#discussion_r854950543
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamesdsp/default.nix b/pkgs/applications/audio/jamesdsp/default.nix
> @@ -2,18 +2,29 @@
> [...]
> +, qtsvg
> +, wrapQtAppsHook
>  , makeDesktopItem
>  , pkg-config
>  , libarchive
>  , fetchpatch
> +, copyDesktopItems
> +, wrapGAppsHook

Thanks for reminding
