From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sigrok: init at 0.5.1
Date: Sun, 23 Jan 2022 12:54:33 +0000
Message-ID: <155625.rc790272621@nixpkgs.nixlore.dev>
In-Reply-To: <155625.patch.b876a7e5493c@nixpkgs.nixlore.dev>
References: <155625@nixpkgs.nixlore.dev> <155625.patch.b876a7e5493c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155625#discussion_r790272621
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sigrok/default.nix b/pkgs/development/python-modules/sigrok/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, pythonCatchConflictsHook
> +, swig
> +, setuptools
> +, numpy
> +, pygobject3
> +}:
> +
> +# build libsgirok plus its Python bindings. Unfortunately it does not appear

> libsgirok
