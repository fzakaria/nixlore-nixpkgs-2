From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix3: init at 20201123
Date: Thu, 26 Nov 2020 14:01:24 +0000
Message-ID: <104908.rc531048548@nixpkgs.nixlore.dev>
In-Reply-To: <104908.patch.a94fd94d5c45@nixpkgs.nixlore.dev>
References: <104908@nixpkgs.nixlore.dev> <104908.patch.a94fd94d5c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104908#discussion_r531048548
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mcomix3/default.nix b/pkgs/applications/graphics/mcomix3/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  buildInputs = [ gobject-introspection gtk3 gdk-pixbuf ];
> +  nativeBuildInputs = [ wrapGAppsHook ];
> +  propagatedBuildInputs = (with python3Packages; [ pillow pygobject3 pycairo ]);
> +
> +  format = "other";
> +
> +  strictDeps = false;

It would be nice to add a comment like the other packages do.
