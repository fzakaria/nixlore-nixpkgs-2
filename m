From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadd-notification-center: 1.7.3 -> 2021-03-10 and service files for dbus and systemd
Date: Sat, 13 Mar 2021 19:51:56 +0000
Message-ID: <113222.rc593793300@nixpkgs.nixlore.dev>
In-Reply-To: <113222.rc593793095@nixpkgs.nixlore.dev>
References: <113222@nixpkgs.nixlore.dev> <113222.rc593793095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113222#discussion_r593793300
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/deadd-notification-center/default.nix b/pkgs/applications/misc/deadd-notification-center/default.nix
> @@ -7,19 +7,25 @@
> [...]
>  , gobject-introspection
>  , libxml2
> +, fetchpatch
>  }:
>  stdenv.mkDerivation rec {
>    pname = "deadd-notification-center";
> -  version = "1.7.3";
> +  version = "2020-03-10";

ahh right of course, fixed
