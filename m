From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nbdime: fix build, add missing dependency
Date: Thu, 21 Oct 2021 07:26:25 +0000
Message-ID: <142432.rc733390844@nixpkgs.nixlore.dev>
In-Reply-To: <142432.patch.845d84003689@nixpkgs.nixlore.dev>
References: <142432@nixpkgs.nixlore.dev> <142432.patch.845d84003689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142432#discussion_r733390844
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-server-mathjax/default.nix b/pkgs/development/python-modules/jupyter-server-mathjax/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    jupyter_server
> +  ];
> +
> +  checkInputs = [
> +    pytest-tornasync
> +    pytestCheckHook
> +  ];
> +  #pythonImportsCheck = [ "jupyter.server.mathjax" ];

Uncomment it?
