From: "wesnel" <wesnel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-basicauth: init at 0.2.0
Date: Thu, 04 Aug 2022 17:26:42 +0000
Message-ID: <185090.rc938066927@nixpkgs.nixlore.dev>
In-Reply-To: <185090.rc937347233@nixpkgs.nixlore.dev>
References: <185090@nixpkgs.nixlore.dev> <185090.rc937347233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185090#discussion_r938066927
X-GitHub-Login: wesnel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-basicauth/default.nix b/pkgs/development/python-modules/flask-basicauth/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "sha256-p9/IfnsOlL8EMxqQ/8J7VdJa8bMpkDHaX2ZLE3k/uFw=";
> +  };
> +
> +  propagatedBuildInputs = [ flask ];
> +
> +  patches = [
> +    (fetchpatch {
> +      # changes imports in tests from flask.ext.basicauth to flask_basicauth

nice, i didn't know / forgot that `fetchpatch` had a `name`. updated. thanks!
