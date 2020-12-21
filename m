From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pop-os-shell: init at 1.1.0
Date: Mon, 21 Dec 2020 11:47:48 +0000
Message-ID: <104160.rc546662671@nixpkgs.nixlore.dev>
In-Reply-To: <104160.rc526915681@nixpkgs.nixlore.dev>
References: <104160@nixpkgs.nixlore.dev> <104160.rc526915681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104160#discussion_r546662671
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

Yes, that is all that can be inferred without any more info. Though people often intend `-or-later` so it does not hurt to ask.
