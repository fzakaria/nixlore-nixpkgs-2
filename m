From: "wesnel" <wesnel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-basicauth: init at 0.2.0
Date: Thu, 04 Aug 2022 17:22:25 +0000
Message-ID: <185090.rc938063272@nixpkgs.nixlore.dev>
In-Reply-To: <185090.rc937346482@nixpkgs.nixlore.dev>
References: <185090@nixpkgs.nixlore.dev> <185090.rc937346482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185090#discussion_r938063272
X-GitHub-Login: wesnel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-basicauth/default.nix b/pkgs/development/python-modules/flask-basicauth/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, fetchFromGitHub
> +, fetchpatch
> +, flask
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "Flask-BasicAuth";

thanks, i updated it to be lowercase. i think i was experimenting with `fetchPypi` at one point, and i had made the name capitalized then to match what's on pypi. i agree that the lowercase feels more correct.
