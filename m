From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] JupyterHub module improvements
Date: Tue, 11 Jan 2022 17:37:09 +0000
Message-ID: <154598.rc782381932@nixpkgs.nixlore.dev>
In-Reply-To: <154598.rc782380929@nixpkgs.nixlore.dev>
References: <154598@nixpkgs.nixlore.dev> <154598.rc782380929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154598#discussion_r782381932
X-GitHub-Login: abbradar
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

`sudospawner` might be useless to merge by itself without necessary support in the module. However, `openapi-core` and `jupyterlab_server` changes are indeed useful on their own, so let's split them.
