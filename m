From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Sun, 25 Sep 2022 09:50:03 +0000
Message-ID: <189091.rc979383285@nixpkgs.nixlore.dev>
In-Reply-To: <189091.rc979317747@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev> <189091.rc979317747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#discussion_r979383285
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pano/default.nix b/pkgs/desktops/gnome/extensions/pano/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  '';
> +
> +  buildPhase =
> +    let
> +      dataDirPaths = lib.concatStringsSep ":" [
> +        "${gnome.gnome-shell}/share/gnome-shell"
> +        "${gnome.mutter}/lib/mutter-10"
> +        "${libgda}/share/gir-1.0"

You are right. Removed.
