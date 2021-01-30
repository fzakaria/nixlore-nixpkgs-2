From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.xviewer: init at 2.8.3
Date: Sat, 30 Jan 2021 17:54:13 +0000
Message-ID: <111292.rc567282063@nixpkgs.nixlore.dev>
In-Reply-To: <111292.rc567263256@nixpkgs.nixlore.dev>
References: <111292@nixpkgs.nixlore.dev> <111292.rc567263256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111292#discussion_r567282063
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/xviewer/default.nix b/pkgs/desktops/cinnamon/xviewer/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +, pkg-config
> +, shared-mime-info
> +, wrapGAppsHook
> +, xapps
> +, yelp-tools }:
> +
> +stdenv.mkDerivation rec {
> +  name = "xviewer";

Ah, of course.
