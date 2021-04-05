From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] free42: add desktop item
Date: Mon, 05 Apr 2021 00:35:31 +0000
Message-ID: <118468.rc606873382@nixpkgs.nixlore.dev>
In-Reply-To: <118468.patch.37515f7df0e7@nixpkgs.nixlore.dev>
References: <118468@nixpkgs.nixlore.dev> <118468.patch.37515f7df0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118468#discussion_r606873382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/free42/default.nix b/pkgs/applications/misc/free42/default.nix
> @@ -49,6 +61,7 @@ stdenv.mkDerivation rec {
>      install -m644 gtk/README $out/share/doc/${pname}/README-GTK
>      install -m644 README $out/share/doc/${pname}/README
>  
> +    install -m644 $desktopItem/share/applications/com.thomasokken.free42.desktop $out/share/applications

Please use copyDesktopItems.
