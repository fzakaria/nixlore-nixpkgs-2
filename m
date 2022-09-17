From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkradiant: init at 1.5-2022-07-31
Date: Sat, 17 Sep 2022 16:09:58 +0000
Message-ID: <189287.rc973601942@nixpkgs.nixlore.dev>
In-Reply-To: <189287.rc967707621@nixpkgs.nixlore.dev>
References: <189287@nixpkgs.nixlore.dev> <189287.rc967707621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189287#discussion_r973601942
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gtkradiant/default.nix b/pkgs/applications/misc/gtkradiant/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +      scons
> +      pkg-config
> +      python
> +      svn
> +      copyDesktopItems
> +    ];
> +
> +  buildInputs = [ glib libxml2 gtk2 libGLU gnome2.gtkglext ];

The whole project is gtk2.
