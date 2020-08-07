From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.jupyterhub: 1.0.0 -> 1.1.0
Date: Fri, 07 Aug 2020 19:35:43 +0000
Message-ID: <94885.rc467232713@nixpkgs.nixlore.dev>
In-Reply-To: <94885.patch.b87332ce67e4@nixpkgs.nixlore.dev>
References: <94885@nixpkgs.nixlore.dev> <94885.patch.b87332ce67e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94885#discussion_r467232713
X-GitHub-Login: jonringer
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

please add yourself as maintainer
