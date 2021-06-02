From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update python3Packages.{markupsafe,jinja2,itsdangerous,werkzeug,flask,click}
Date: Wed, 02 Jun 2021 19:39:00 +0000
Message-ID: <125414.rc644267414@nixpkgs.nixlore.dev>
In-Reply-To: <125414.patch.aabd5a8fd556@nixpkgs.nixlore.dev>
References: <125414@nixpkgs.nixlore.dev> <125414.patch.aabd5a8fd556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125414#discussion_r644267414
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask/default.nix b/pkgs/development/python-modules/flask/default.nix
> @@ -1,28 +1,47 @@
> [...]
> +    longDescription = ''
> +      Flask is a lightweight WSGI web application framework. It is
> +      designed to make getting started quick and easy, with the ability
> +      to scale up to complex applications. It began as a simple wrapper
> +      around Werkzeug and Jinja and has become one of the most popular
> +      Python web application frameworks.
> +    '';
>      license = licenses.bsd3;

Missing maintainer :(
