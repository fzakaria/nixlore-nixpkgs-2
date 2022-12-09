From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kodiPackages.youtube:_6.8.18+matrix.1_=E2=86=92?= =?utf-8?q?_6.8.22+matrix.1?=
Date: Fri, 09 Dec 2022 19:00:09 +0000
Message-ID: <205249.rc1044750269@nixpkgs.nixlore.dev>
In-Reply-To: <205249.rc1044236131@nixpkgs.nixlore.dev>
References: <205249@nixpkgs.nixlore.dev> <205249.rc1044236131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205249#discussion_r1044750269
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/youtube/default.nix b/pkgs/applications/video/kodi/addons/youtube/default.nix
> @@ -23,15 +23,6 @@ buildKodiAddon rec {
>      };
>    };
>  
> -  patches = [
> -    # This patch can be removed once https://github.com/anxdpanic/plugin.video.youtube/pull/260 has been merged.
> -    (fetchpatch {

Oops! Done.
