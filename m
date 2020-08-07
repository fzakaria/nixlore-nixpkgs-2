From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jupyterhub, jupyter-telemetry: 1.0.0 -> 1.1.0, init at 0.1.0
Date: Fri, 07 Aug 2020 18:00:24 +0000
Message-ID: <94866.rc467189647@nixpkgs.nixlore.dev>
In-Reply-To: <94866.rc467178926@nixpkgs.nixlore.dev>
References: <94866@nixpkgs.nixlore.dev> <94866.rc467178926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94866#discussion_r467189647
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-telemetry/default.nix b/pkgs/development/python-modules/jupyter-telemetry/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, traitlets
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "jupyter_telemetry";
> +  version = "0.1.0";
> +
> +  src = fetchPypi {

Commit messages are fixed.
