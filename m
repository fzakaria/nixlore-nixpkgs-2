From: "HolgerPeters" <HolgerPeters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinx-autobuild: init at 2020.9.1
Date: Sun, 17 Jan 2021 10:57:48 +0000
Message-ID: <109565.rc559155107@nixpkgs.nixlore.dev>
In-Reply-To: <109565.rc559096349@nixpkgs.nixlore.dev>
References: <109565@nixpkgs.nixlore.dev> <109565.rc559096349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109565#discussion_r559155107
X-GitHub-Login: HolgerPeters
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

i think we already fetch from that pypi space in this PR, don't we?
