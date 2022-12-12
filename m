From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.youtube-quality: replace with mpvScripts.quality-menu v3.0.1
Date: Mon, 12 Dec 2022 11:11:13 +0000
Message-ID: <179743.rc1045692626@nixpkgs.nixlore.dev>
In-Reply-To: <179743.patch.48bdd30eb889@nixpkgs.nixlore.dev>
References: <179743@nixpkgs.nixlore.dev> <179743.patch.48bdd30eb889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179743#discussion_r1045692626
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/quality-menu.nix b/pkgs/applications/video/mpv/scripts/quality-menu.nix
> @@ -5,33 +5,33 @@
>  }:
>  
>  stdenvNoCC.mkDerivation rec {
> -  pname = "mpv-youtube-quality";
> -  version = "unstable-2020-02-11";
> +  pname = "quality-menu";
> +  version = "2.1.1";

[3.0.1](https://github.com/christoph-heinrich/mpv-quality-menu/releases/tag/v3.0.1) is released.
