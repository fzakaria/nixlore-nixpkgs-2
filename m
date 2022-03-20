From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.4.4 -> 30.0.0
Date: Sun, 20 Mar 2022 18:22:19 +0000
Message-ID: <164868.rc830654990@nixpkgs.nixlore.dev>
In-Reply-To: <164868.patch.ab6bd2483571@nixpkgs.nixlore.dev>
References: <164868@nixpkgs.nixlore.dev> <164868.patch.ab6bd2483571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164868#discussion_r830654990
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -137,24 +140,15 @@ stdenv.mkDerivation rec {
> [...]
> -
> -    # Install official branding icons
> +      ./other-licenses/branding/palemoon/official/palemoon.desktop
>      for iconname in default{16,22,24,32,48,256} mozicon128; do
>        n=''${iconname//[^0-9]/}
>        size=$n"x"$n
> -      install -Dm644 ./palemoon/branding/official/$iconname.png $out/share/icons/hicolor/$size/apps/palemoon.png
> +      install -Dm644 ./other-licenses/branding/palemoon/official/$iconname.png $out/share/icons/hicolor/$size/apps/palemoon.png

What does `other-licenses` mean here?
Yes, it is just a directory name, but is there something we should pay attention here?
