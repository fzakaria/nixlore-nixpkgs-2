From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mat2: init at 0.12.0
Date: Fri, 12 Mar 2021 10:50:41 +0000
Message-ID: <116005.rc593082153@nixpkgs.nixlore.dev>
In-Reply-To: <116005.rc592826618@nixpkgs.nixlore.dev>
References: <116005@nixpkgs.nixlore.dev> <116005.rc592826618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116005#discussion_r593082153
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +, gdk-pixbuf
> +, gobject-introspection
> +, librsvg
> +, poppler_gi
> +, mutagen
> +, pygobject3
> +, pycairo
> +}:

They are more or less ordered by appearance inthe expression.
