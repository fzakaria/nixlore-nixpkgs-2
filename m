From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vivaldi-ffmpeg-codecs 112.0.5615.49 -> 111306
Date: Thu, 20 Jul 2023 19:12:59 +0000
Message-ID: <243786.rc1269864039@nixpkgs.nixlore.dev>
In-Reply-To: <243786.patch.ef2752b8068a@nixpkgs.nixlore.dev>
References: <243786@nixpkgs.nixlore.dev> <243786.patch.ef2752b8068a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243786#discussion_r1269864039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix b/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix
> @@ -1,30 +1,32 @@
> [...]
>    pname = "chromium-codecs-ffmpeg-extra";
> -  version = "112.0.5615.49";
> +  version = "111306";
>  
>    src = fetchurl {
> -    url = "https://launchpadlibrarian.net/660647727/${pname}_${version}-0ubuntu0.18.04.1_amd64.deb";
> -    sha256 = "sha256-mHjvjRG+toRcsOMca+JPXNZPgyQROH2qtSpBPHLmt3s=";
> +    url = "https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_34.snap";

Do we really need to use snap?
