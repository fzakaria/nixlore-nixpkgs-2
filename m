From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: fallback to web.archive.org links
Date: Tue, 20 Sep 2022 14:51:58 +0000
Message-ID: <191492.rc975473980@nixpkgs.nixlore.dev>
In-Reply-To: <191492.rc973632678@nixpkgs.nixlore.dev>
References: <191492@nixpkgs.nixlore.dev> <191492.rc973632678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191492#discussion_r975473980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -95,6 +95,7 @@ let
>      x86_64-linux = fetchurl {
>        urls = [
>          "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz"
> +        "https://web.archive.org/web/20220916130350/https://tor.eff.org/dist/torbreawser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz"

We can request the date ``*`` but then it still needs to be uploaded to web.archive.org before deletion.
