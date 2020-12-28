From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openbabel: 2.4 -> 3.1.1
Date: Mon, 28 Dec 2020 22:15:32 +0000
Message-ID: <107845.rc549503379@nixpkgs.nixlore.dev>
In-Reply-To: <107845.patch.a8bb8fcab274@nixpkgs.nixlore.dev>
References: <107845@nixpkgs.nixlore.dev> <107845.patch.a8bb8fcab274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107845#discussion_r549503379
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openbabel/default.nix b/pkgs/development/libraries/openbabel/default.nix
> @@ -1,34 +1,26 @@
> [...]
> +  pythonMajorMinor = python.sourceVersion.major + "." + python.sourceVersion.minor;
> +  builder = ./builder_python_bindings_enabled.sh;
> +
>    meta = {
>      description = "A toolbox designed to speak the many languages of chemical data";
>      homepage = "http://openbabel.org";
>      platforms = stdenv.lib.platforms.all;
> -    maintainers = [ ];

Please don't leave the package without maintainers.
