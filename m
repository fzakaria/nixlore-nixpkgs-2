From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 9.0.9 -> 9.5
Date: Wed, 03 Jun 2020 07:25:57 +0000
Message-ID: <89385.rc434361384@nixpkgs.nixlore.dev>
In-Reply-To: <89385.patch.468091a62340@nixpkgs.nixlore.dev>
References: <89385@nixpkgs.nixlore.dev> <89385.patch.468091a62340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89385#discussion_r434361384
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -90,19 +90,19 @@ let
> [...]
>  
>    lang = "en-US";
>  
>    srcs = {
>      x86_64-linux = fetchurl {
>        url = "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz";
> -      sha256 = "0ws4s0jn559j1ih60wqspxvr5wpqww29kzk0xzzbr56wfyahp4fg";
> +      sha256 = "sha256-CPygaVSxEZKRsdKY9ZaD6bRL1CjbEhWjxWLzN7/4jlA=";

Please don't use any SRI hashes in `nixpkgs`. We still have Nix 2.0 as minimum version which doesn't support those. See also #89275.
