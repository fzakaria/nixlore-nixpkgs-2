From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] JupyterHub module improvements
Date: Tue, 11 Jan 2022 17:35:47 +0000
Message-ID: <154598.rc782380929@nixpkgs.nixlore.dev>
In-Reply-To: <154598.patch.31ca77b5dea5@nixpkgs.nixlore.dev>
References: <154598@nixpkgs.nixlore.dev> <154598.patch.31ca77b5dea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154598#discussion_r782380929
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sudospawner/default.nix b/pkgs/development/python-modules/sudospawner/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, jupyterhub
> +, notebook
> +, escapism
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sudospawner";
> +  version = "0.5.2";

nixos modules usually take a while for them to get merged. I would recommend factoring this out to another PR.
