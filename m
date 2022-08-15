From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nbclassic: fix build failure due to nodejs deps
Date: Mon, 15 Aug 2022 09:31:35 +0000
Message-ID: <186703.rc945565114@nixpkgs.nixlore.dev>
In-Reply-To: <186703@nixpkgs.nixlore.dev>
References: <186703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186703#discussion_r945565114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notebook_shim/default.nix b/pkgs/development/python-modules/notebook_shim/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    homepage = "https://github.com/jupyter/notebook_shim";
> +    license = licenses.bsd3;
> +    description = "Switch frontends to Jupyter Server.";
> +    longDescription = ''
> +      This project provides a way for JupyterLab and other frontends to switch
> +      to Jupyter Server for their Python Web application backend.
> +    '';
> +    maintainers = with maintainers; [ friedelino ];

```suggestion
    description = "Switch frontends to Jupyter Server.";
    longDescription = ''
      This project provides a way for JupyterLab and other frontends to switch
      to Jupyter Server for their Python Web application backend.
    '';
    homepage = "https://github.com/jupyter/notebook_shim";
    license = licenses.bsd3;
    maintainers = with maintainers; [ friedelino ];
```
