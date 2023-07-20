From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vivaldi-ffmpeg-codecs 112.0.5615.49 -> 111306
Date: Thu, 20 Jul 2023 19:27:59 +0000
Message-ID: <243786.rc1269880007@nixpkgs.nixlore.dev>
In-Reply-To: <243786.rc1269863322@nixpkgs.nixlore.dev>
References: <243786@nixpkgs.nixlore.dev> <243786.rc1269863322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243786#discussion_r1269880007
X-GitHub-Login: FPtje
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

I've removed @lluchs, as their last commit is from 2018. Both @betaboon and @cawilliamson have made commits in the past year.

I've only removed lluchs from this file.  They are also the sole maintainer of cups drivers and the first (out of two) of tectonic. Should I remove them from the entirety of nixpkgs in this PR or just from this file?
