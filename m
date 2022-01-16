From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flask: depend on setuptools
Date: Sun, 16 Jan 2022 18:13:39 +0000
Message-ID: <155245.rc785477293@nixpkgs.nixlore.dev>
In-Reply-To: <155245.patch.f33c932ad2df@nixpkgs.nixlore.dev>
References: <155245@nixpkgs.nixlore.dev> <155245.patch.f33c932ad2df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155245#discussion_r785477293
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask/default.nix b/pkgs/development/python-modules/flask/default.nix
> @@ -26,6 +27,7 @@ buildPythonPackage rec {
>      itsdangerous
>      jinja2
>      werkzeug
> +    setuptools

Might be worth including a comment here if it isn't a dependency in setup.py to make it clear why this is here, or it might end up getting removed by a well-meaning maintainer in future.
