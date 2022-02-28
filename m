From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jupyter-lsp: init at 1.5.1
Date: Mon, 28 Feb 2022 21:44:14 +0000
Message-ID: <162023.rc816273012@nixpkgs.nixlore.dev>
In-Reply-To: <162023.rc815502783@nixpkgs.nixlore.dev>
References: <162023@nixpkgs.nixlore.dev> <162023.rc815502783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162023#discussion_r816273012
X-GitHub-Login: doronbehar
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

> NIT

:+1:.
