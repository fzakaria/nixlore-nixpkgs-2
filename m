From: "PulellaP" <PulellaP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change link and hash for linux64
Date: Wed, 21 Jul 2021 23:51:38 +0000
Message-ID: <130996.rc674417538@nixpkgs.nixlore.dev>
In-Reply-To: <130996.rc674412580@nixpkgs.nixlore.dev>
References: <130996@nixpkgs.nixlore.dev> <130996.rc674412580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130996#discussion_r674417538
X-GitHub-Login: PulellaP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -94,8 +94,8 @@ let
>  
>    srcs = {
>      x86_64-linux = fetchurl {
> -      url = "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz";
> -      sha256 = "16zk7d0sxm2j00vb002mjj38wxcxxlahnfdb9lmkmkfms9p9xfkb";
> +      url = "https://www.torproject.org/dist/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz";

You'll notice that if you go to this link https://dist.torproject.org/torbrowser/ the latest stable is 10.5.3, but that directory only holds android versions. For whatever reason this link 
https://dist.torproject.org/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz
does not work but this one
https://www.torproject.org/dist/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz
does work. The link that works was taken from the tor projects downloads page. I would think that the tor project is encouraging us to use the link provided there.
