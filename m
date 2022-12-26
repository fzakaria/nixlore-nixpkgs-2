From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayidle: 1.7.1 -> 1.8.0
Date: Mon, 26 Dec 2022 21:56:08 +0000
Message-ID: <204890.rc1057351305@nixpkgs.nixlore.dev>
In-Reply-To: <204890.rc1045127868@nixpkgs.nixlore.dev>
References: <204890@nixpkgs.nixlore.dev> <204890.rc1045127868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204890#discussion_r1057351305
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/idle.nix b/pkgs/applications/window-managers/sway/idle.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>  
>    mesonFlags = [ "-Dman-pages=enabled" "-Dlogind=${if systemdSupport then "enabled" else "disabled"}" ];
>  
> -  # Remove the `%zu` patch for the next release after 1.7.1.
> +  # Remove the `%zu` patch for the next release after 1.8.0.
>    # https://github.com/swaywm/swayidle/commit/e81d40fca7533f73319e76e42fa9694b21cc9e6e

Thanks :) And sorry for the long delay - I finally got around to handling this PR.
