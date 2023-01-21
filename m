From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] kodi: 19.4 -> 20.0
Date: Sat, 21 Jan 2023 22:27:30 +0000
Message-ID: <201835.rc1083342893@nixpkgs.nixlore.dev>
In-Reply-To: <201835@nixpkgs.nixlore.dev>
References: <201835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201835#discussion_r1083342893
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/invidious/default.nix b/pkgs/applications/video/kodi/addons/invidious/default.nix
> @@ -6,7 +6,7 @@ buildKodiAddon rec {
>    version = "0.1.0+matrix.1";
>  
>    src = fetchzip {
> -    url = "https://mirrors.kodi.tv/addons/matrix/${namespace}/${namespace}-${version}.zip";
> +    url = "https://mirrors.kodi.tv/addons/nexus/${namespace}/${namespace}-${version}.zip";

While not a packaging issue, this addon has several problems:
1. the default invidious URL is no longer active (has been fixed upstream: https://github.com/TheAssassin/kodi-invidious-plugin/commit/5474b454d20f16e924a936a49e1c7735f5d9bacb )
2. the search does not work, so one can only see Trending and Popular videos

All in all, I don't know if this module is worth keeping
