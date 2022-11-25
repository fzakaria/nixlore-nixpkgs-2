From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] kodi: addon updates
Date: Fri, 25 Nov 2022 21:06:18 +0000
Message-ID: <201836.rc1032686290@nixpkgs.nixlore.dev>
In-Reply-To: <201836.patch.052ec011cd6e@nixpkgs.nixlore.dev>
References: <201836@nixpkgs.nixlore.dev> <201836.patch.052ec011cd6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201836#discussion_r1032686290
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/iagl/default.nix b/pkgs/applications/video/kodi/addons/iagl/default.nix
> @@ -3,13 +3,13 @@
> [...]
> +  version = "3.0.6";
>  
>    src = fetchFromGitHub {
>      owner = "zach-morris";
>      repo = "plugin.program.iagl";
>      rev = version;
> -    sha256 = "sha256-Ha9wUHURPql6xew5bUd33DpgRt+8vwIHocxPopmXj4c=";
> +    sha256 = "sha256-fwPrNDsEGoysHbl9k9cRYKlr3MxDRiUmJhSsWVT2HHQ=";

install works. downloading games from archive works, just not able to launch any games because of missing emulators.

Edit: after installing the libretro-genplus addon I was able to launch sega genesis games. Tried a couple and works well with a generic game controller.
