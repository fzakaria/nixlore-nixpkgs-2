From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 5.1.4 -> 5.1.5
Date: Sat, 16 Apr 2022 18:17:54 +0000
Message-ID: <167234.rc851657062@nixpkgs.nixlore.dev>
In-Reply-To: <167234.rc851656240@nixpkgs.nixlore.dev>
References: <167234@nixpkgs.nixlore.dev> <167234.rc851656240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167234#discussion_r851657062
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
> @@ -1,16 +1,51 @@
> [...]
> +, enableOSM ? true
> +, osm-gps-map
> +, glib-networking
> +, enableGraphviz ? true
> +, graphviz
> +, enableGhostscript ? true
> +, ghostscript
> +}:

nixpkgs-fmt does it this way
