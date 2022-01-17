From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flask: depend on setuptools
Date: Mon, 17 Jan 2022 07:05:00 +0000
Message-ID: <155245.rc785683728@nixpkgs.nixlore.dev>
In-Reply-To: <155245.rc785477293@nixpkgs.nixlore.dev>
References: <155245@nixpkgs.nixlore.dev> <155245.rc785477293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155245#discussion_r785683728
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask/default.nix b/pkgs/development/python-modules/flask/default.nix
> @@ -26,6 +27,7 @@ buildPythonPackage rec {
>      itsdangerous
>      jinja2
>      werkzeug
> +    setuptools

even better would be to report it to flask upstream. Most package authors don't realize that having setuptools as build system doesn't automatically mean it will be available during runtime.
