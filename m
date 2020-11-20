From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pop-os-shell: init at 1.1.0
Date: Fri, 20 Nov 2020 09:15:48 +0000
Message-ID: <104160.rc527553530@nixpkgs.nixlore.dev>
In-Reply-To: <104160.rc526915681@nixpkgs.nixlore.dev>
References: <104160@nixpkgs.nixlore.dev> <104160.rc526915681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104160#discussion_r527553530
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix b/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  nativeBuildInputs = [ glib nodePackages.typescript ];
> +
> +  makeFlags = [ "INSTALLBASE=$(out)/share/gnome-shell/extensions" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Keyboard-driven layer for GNOME Shell";
> +    license = licenses.gpl3;

That is just license terms, it needs to be explicitly specified whether the copyright owner allows using latter versions of the license, see the GNU links in the [Discourse threads](https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206).
