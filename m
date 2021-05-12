From: "fitzgibbon" <fitzgibbon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-inform7: init at unstable-2021-04-06
Date: Wed, 12 May 2021 15:36:42 +0000
Message-ID: <122642.rc631156028@nixpkgs.nixlore.dev>
In-Reply-To: <122642.rc630810222@nixpkgs.nixlore.dev>
References: <122642@nixpkgs.nixlore.dev> <122642.rc630810222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122642#discussion_r631156028
X-GitHub-Login: fitzgibbon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-inform7/default.nix b/pkgs/applications/editors/gnome-inform7/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +      sha256 = "eRh/9pYvdfbdbdJQ7pYMLq5p91I+rtyb/AqEGfakjKs=";
> +    };
> +    nativeBuildInputs = [ meson ninja pkg-config docbook2x docbook_xml_xslt ];
> +    buildInputs = [
> +      gnome3.gtk
> +      gobjectIntrospection
> +      gnome3.vala
> +      gnome2.gtk-doc

Fixed all these obsolete package names. This is my first contribution so I'm learning as I go, sorry -- is there a convenient reference somewhere to work out which names are deprecated and which are preferred?
