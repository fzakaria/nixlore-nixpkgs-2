From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.jupyterlab: 2.2.9 -> 3.0.11
Date: Tue, 29 Dec 2020 14:37:31 +0000
Message-ID: <107869.rc549727603@nixpkgs.nixlore.dev>
In-Reply-To: <107869.patch.5de6e55c9e65@nixpkgs.nixlore.dev>
References: <107869@nixpkgs.nixlore.dev> <107869.patch.5de6e55c9e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107869#discussion_r549727603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab_server/default.nix b/pkgs/development/python-modules/jupyterlab_server/default.nix
> @@ -1,26 +1,27 @@
> [...]
>      inherit pname version;
> -    sha256 = "5431d9dde96659364b7cc877693d5d21e7b80cea7ae3959ecc2b87518e5f5d8c";
> +    sha256 = "0669n1wqmg3adxcqikrs5z7qy7pikl5vcc4v29qnrlfkailw6l0k";
>    };
>  
> -  checkInputs = [ requests pytest ];
> -  propagatedBuildInputs = [ notebook jsonschema pyjson5 ];
> +  checkInputs = [ pytest ];

Can we use pytestCheckHook here?
