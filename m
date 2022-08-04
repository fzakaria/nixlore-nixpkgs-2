From: "wesnel" <wesnel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-basicauth: init at 0.2.0
Date: Thu, 04 Aug 2022 17:17:44 +0000
Message-ID: <185090.rc938059422@nixpkgs.nixlore.dev>
In-Reply-To: <185090.rc937345059@nixpkgs.nixlore.dev>
References: <185090@nixpkgs.nixlore.dev> <185090.rc937345059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185090#discussion_r938059422
X-GitHub-Login: wesnel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-basicauth/default.nix b/pkgs/development/python-modules/flask-basicauth/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, fetchpatch
> +, flask
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "Flask-BasicAuth";
> +  version = "0.2.0";

my apologies, i intended to use the `v0.2.0` tag. i have updated `rev` and `sha256` accordingly.
