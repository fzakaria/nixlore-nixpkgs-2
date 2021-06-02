From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update python3Packages.{markupsafe,jinja2,itsdangerous,werkzeug,flask,click}
Date: Wed, 02 Jun 2021 19:39:21 +0000
Message-ID: <125414.rc644267607@nixpkgs.nixlore.dev>
In-Reply-To: <125414.patch.15fb65bed6d0@nixpkgs.nixlore.dev>
References: <125414@nixpkgs.nixlore.dev> <125414.patch.15fb65bed6d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125414#discussion_r644267607
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/werkzeug/default.nix b/pkgs/development/python-modules/werkzeug/default.nix
> @@ -1,30 +1,56 @@
> [...]
> +    description = "The comprehensive WSGI web application library";
> +    longDescription = ''
> +      Werkzeug is a comprehensive WSGI web application library. It
> +      began as a simple collection of various utilities for WSGI
> +      applications and has become one of the most advanced WSGI
> +      utility libraries.
> +    '';
>      license = licenses.bsd3;

Missing maintainer :(
