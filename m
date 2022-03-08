From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jamesdsp: add PulseAudio support
Date: Tue, 08 Mar 2022 14:13:37 +0000
Message-ID: <163170.rc821701830@nixpkgs.nixlore.dev>
In-Reply-To: <163170.rc821590974@nixpkgs.nixlore.dev>
References: <163170@nixpkgs.nixlore.dev> <163170.rc821590974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163170#discussion_r821701830
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamesdsp/default.nix b/pkgs/applications/audio/jamesdsp/default.nix
> @@ -2,18 +2,27 @@
> [...]
> +, copyDesktopItems
> +, wrapGAppsHook
> +, usePipewire ? false
> +, usePulseaudio ? false
>  }:
>  
> -mkDerivation rec{
> +mkDerivation rec {

looks good, already added
