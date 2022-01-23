From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [staging-next] Fix meson builds
Date: Sun, 23 Jan 2022 03:58:03 +0000
Message-ID: <156192.rc790217835@nixpkgs.nixlore.dev>
In-Reply-To: <156192.rc790217536@nixpkgs.nixlore.dev>
References: <156192@nixpkgs.nixlore.dev> <156192.rc790217536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156192#discussion_r790217835
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/scrcpy/default.nix b/pkgs/misc/scrcpy/default.nix
> @@ -47,7 +47,6 @@ stdenv.mkDerivation rec {
>      echo -n > server/meson.build
>    '';
>  
> -  mesonFlags = [ "-Doverride_server_path=${prebuilt_server}" ];

From what I could tell the option was changed to a boolean `portable` in https://github.com/Genymobile/scrcpy/commit/eb34098add981aebd0c9aaed89ea9fa04d9ce798 but I didn't look further into it. Maybe @tomberek knows
