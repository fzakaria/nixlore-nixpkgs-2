From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: fallback to web.archive.org links
Date: Wed, 28 Sep 2022 14:27:17 +0000
Message-ID: <191492.rc982479834@nixpkgs.nixlore.dev>
In-Reply-To: <191492.rc973632678@nixpkgs.nixlore.dev>
References: <191492@nixpkgs.nixlore.dev> <191492.rc973632678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191492#discussion_r982479834
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -95,6 +95,7 @@ let
>      x86_64-linux = fetchurl {
>        urls = [
>          "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz"
> +        "https://web.archive.org/web/20220916130350/https://tor.eff.org/dist/torbreawser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz"

Would a comment on the timestamp be good enough?
