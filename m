From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jupyter-lsp: init at 1.5.1
Date: Sun, 27 Feb 2022 22:45:31 +0000
Message-ID: <162023.rc815502819@nixpkgs.nixlore.dev>
In-Reply-To: <162023.patch.a4c46b5318cd@nixpkgs.nixlore.dev>
References: <162023@nixpkgs.nixlore.dev> <162023.patch.a4c46b5318cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162023#discussion_r815502819
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab-lsp/default.nix b/pkgs/development/python-modules/jupyterlab-lsp/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    jupyterlab
> +    jupyter-lsp
> +  ];
> +  # No tests
> +  doCheck = false;
> +  pythonImportsCheck = ["jupyterlab_lsp"];

```suggestion
  pythonImportsCheck = [ "jupyterlab_lsp" ];
```
