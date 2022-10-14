From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser-bundle-bin: 11.5.2 -> 11.5.4
Date: Fri, 14 Oct 2022 20:41:39 +0000
Message-ID: <195780.rc996132888@nixpkgs.nixlore.dev>
In-Reply-To: <195780.rc996090574@nixpkgs.nixlore.dev>
References: <195780@nixpkgs.nixlore.dev> <195780.rc996090574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195780#discussion_r996132888
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -97,17 +97,19 @@ let
>          "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz"
>          "https://tor.eff.org/dist/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz"
>          "https://tor.calyxinstitute.org/dist/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz"
> +        "https://archive.torproject.org/tor-package-archive/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz"

the other mirrors can occasionally be useful if `torproject.org` is blocked (which happens in the wild for some dumb fortinet configs) so imho some redundancy is better
