From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinx-autobuild: init at 2020.9.1
Date: Sun, 17 Jan 2021 10:21:55 +0000
Message-ID: <109565.rc559135599@nixpkgs.nixlore.dev>
In-Reply-To: <109565.rc559096349@nixpkgs.nixlore.dev>
References: <109565@nixpkgs.nixlore.dev> <109565.rc559096349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109565#discussion_r559135599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-autobuild/default.nix b/pkgs/development/python-modules/sphinx-autobuild/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  # No tests included.
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ sphinx  livereload ];
> +
> +  meta = with lib; {
> +    description = "Rebuild Sphinx documentation on changes, with live-reload in the browser.";
> +    homepage = "https://github.com/GaretJax/sphinx_autobuild";

I think we should also fetch https://pypi.org/project/sphinx-autobuild/ then.
