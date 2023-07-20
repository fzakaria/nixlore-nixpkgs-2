From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vivaldi-ffmpeg-codecs 112.0.5615.49 -> 111306
Date: Thu, 20 Jul 2023 23:23:24 +0000
Message-ID: <243786.rc1270093672@nixpkgs.nixlore.dev>
In-Reply-To: <243786.rc1269863322@nixpkgs.nixlore.dev>
References: <243786@nixpkgs.nixlore.dev> <243786.rc1269863322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243786#discussion_r1270093672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix b/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix
> @@ -1,30 +1,32 @@
> [...]
>  
>    meta = with lib; {
>      description = "Additional support for proprietary codecs for Vivaldi";
>      homepage    = "https://ffmpeg.org/";
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      license     = licenses.lgpl21;
> -    maintainers = with maintainers; [ betaboon cawilliamson lluchs ];
> +    maintainers = with maintainers; [ betaboon cawilliamson lluchs fptje ];

lluchs at least did a PR in May, I just wanted to clean this package a bit up because the other 3 maintainer are not that eager with updates.
