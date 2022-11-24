From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] kodi: addon updates
Date: Thu, 24 Nov 2022 21:51:59 +0000
Message-ID: <201836.rc1031870832@nixpkgs.nixlore.dev>
In-Reply-To: <201836@nixpkgs.nixlore.dev>
References: <201836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201836#discussion_r1031870832
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/svtplay/default.nix b/pkgs/applications/video/kodi/addons/svtplay/default.nix
> @@ -2,13 +2,13 @@
>  buildKodiAddon rec {
>    pname = "svtplay";
>    namespace = "plugin.video.svtplay";
> -  version = "5.1.12";
> +  version = "5.1.16";

seems like version 5.1.16 is meant for kodi 20. It does not work with kodi 19 as in this PR. Version 5.1.15 does work with kodi 19 for me.
