From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jupyter extensions
Date: Tue, 18 Jul 2023 22:19:58 +0000
Message-ID: <243220.rc1267353593@nixpkgs.nixlore.dev>
In-Reply-To: <243220.patch.5f35b11a0d87@nixpkgs.nixlore.dev>
References: <243220@nixpkgs.nixlore.dev> <243220.patch.5f35b11a0d87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243220#discussion_r1267353593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-contrib-nbextensions/default.nix b/pkgs/development/python-modules/jupyter-contrib-nbextensions/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    jupyter-contrib-core
> +    jupyter-highlight-selected-word
> +    jupyter-nbextensions-configurator
> +    lxml
> +  ];
> +

same here https://github.com/ipython-contrib/jupyter_contrib_nbextensions/tree/master/tests
