From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.diagrams: init at 0.17.0
Date: Sun, 21 Mar 2021 02:56:23 +0000
Message-ID: <101533.rc598211649@nixpkgs.nixlore.dev>
In-Reply-To: <101533.patch.0fcd1f63d529@nixpkgs.nixlore.dev>
References: <101533@nixpkgs.nixlore.dev> <101533.patch.0fcd1f63d529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101533#discussion_r598211649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +    substituteInPlace setup.py \
> +      --replace 'setup(**setup_kwargs)' "''${spacedSetup}" \
> +      --replace 'graphviz>=0.13.2,<0.14.0' 'graphviz>=0.14.0,<0.15.0' \
> +      --replace ", 'jinja2>=2.10,<3.0'" ""  # not used when building from the source tarball
> +
> +    # scan dirs for pngs, building up the (directory, files) structure for data_files
> +    {

Please convert this into a patch.
