From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vivaldi-ffmpeg-codecs 112.0.5615.49 -> 111306
Date: Thu, 20 Jul 2023 19:21:27 +0000
Message-ID: <243786.rc1269873894@nixpkgs.nixlore.dev>
In-Reply-To: <243786.rc1269864039@nixpkgs.nixlore.dev>
References: <243786@nixpkgs.nixlore.dev> <243786.rc1269864039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243786#discussion_r1269873894
X-GitHub-Login: FPtje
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

I'm not happy with it, but for now I'm afraid so. It's what the Vivaldi official download uses for both its deb and rpm file. In [this forum thread](https://forum.vivaldi.net/topic/88884/page-crash-due-to-read-out-of-range-on-nixos) I've been asking around for a better way. I intend to improve it once  I dive deeper into it. For now, however, I would like to get a fix merged quickly, to get a working vivaldi again.
