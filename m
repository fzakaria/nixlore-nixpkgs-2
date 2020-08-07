From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.jupyterhub: 1.0.0 -> 1.1.0
Date: Fri, 07 Aug 2020 23:25:10 +0000
Message-ID: <94885.rc467325808@nixpkgs.nixlore.dev>
In-Reply-To: <94885.rc467232713@nixpkgs.nixlore.dev>
References: <94885@nixpkgs.nixlore.dev> <94885.rc467232713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94885#discussion_r467325808
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-telemetry/default.nix b/pkgs/development/python-modules/jupyter-telemetry/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  propagatedBuildInputs = [
> +    python-json-logger jsonschema ruamel_yaml traitlets
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Telemetry for Jupyter Applications and extensions";
> +    homepage = "https://jupyter-telemetry.readthedocs.io/";
> +    license = licenses.bsd3;

Done. https://github.com/NixOS/nixpkgs/blob/b87332ce67e49c2620c267493d0ba49e678faa19/pkgs/development/python-modules/jupyter-telemetry/default.nix#L30
