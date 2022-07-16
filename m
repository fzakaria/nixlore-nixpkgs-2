From: "Awkor" <Awkor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: add optional dbus dependency
Date: Sat, 16 Jul 2022 01:06:51 +0000
Message-ID: <181587.rc922594508@nixpkgs.nixlore.dev>
In-Reply-To: <181587.rc922299008@nixpkgs.nixlore.dev>
References: <181587@nixpkgs.nixlore.dev> <181587.rc922299008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181587#discussion_r922594508
X-GitHub-Login: Awkor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jellyfin-media-player/default.nix b/pkgs/applications/video/jellyfin-media-player/default.nix
> @@ -74,6 +75,8 @@ mkDerivation rec {
>      "-DCMAKE_BUILD_TYPE=Release"
>      "-DQTROOT=${qtbase}"
>      "-GNinja"
> +  ] ++ lib.optional (!withDbus) [

Understood, thanks!
