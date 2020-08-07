From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jupyterhub, jupyter-telemetry: 1.0.0 -> 1.1.0, init at 0.1.0
Date: Fri, 07 Aug 2020 18:49:16 +0000
Message-ID: <94866.rc467212011@nixpkgs.nixlore.dev>
In-Reply-To: <94866.rc467203635@nixpkgs.nixlore.dev>
References: <94866@nixpkgs.nixlore.dev> <94866.rc467203635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94866#discussion_r467212011
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-telemetry/default.nix b/pkgs/development/python-modules/jupyter-telemetry/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, jsonschema
> +, ruamel_yaml
> +, traitlets
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "jupyter_telemetry";
> +  version = "0.1.0";

I noticed two things: https://github.com/jupyter/telemetry/blob/341f34421d73f11ec5538da8b04a52eb632f7511/setup.py#L33

and 

https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/development/python-modules/jupyterhub/default.nix#L57

It seems like these is more appropriate?
