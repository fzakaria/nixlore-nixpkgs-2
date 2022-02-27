From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jupyter-lsp: init at 1.5.1
Date: Sun, 27 Feb 2022 22:45:18 +0000
Message-ID: <162023.rc815502783@nixpkgs.nixlore.dev>
In-Reply-To: <162023.patch.1abbb7892675@nixpkgs.nixlore.dev>
References: <162023@nixpkgs.nixlore.dev> <162023.patch.1abbb7892675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162023#discussion_r815502783
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-lsp/default.nix b/pkgs/development/python-modules/jupyter-lsp/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    jupyter_server
> +  ];
> +  # tests require network
> +  doCheck = false;
> +  pythonImportsCheck = ["jupyter_lsp"];

NIT
```suggestion
  pythonImportsCheck = [ "jupyter_lsp" ];
```
