From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-basicauth: init at 0.2.0
Date: Fri, 05 Aug 2022 00:07:09 +0000
Message-ID: <185090.rc938343082@nixpkgs.nixlore.dev>
In-Reply-To: <185090.rc937346482@nixpkgs.nixlore.dev>
References: <185090@nixpkgs.nixlore.dev> <185090.rc937346482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185090#discussion_r938343082
X-GitHub-Login: mweinelt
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

Names should adhere to what is described in PEP503, see https://peps.python.org/pep-0503/#normalized-names.

> This PEP references the concept of a “normalized” project name. As per PEP 426 the only valid characters in a name are the ASCII alphabet, ASCII numbers, ., -, and _. **The name should be lowercased with all runs of the characters ., -, or _ replaced with a single - character.**

(Emphasis mine)
