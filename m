From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.jupyterlab: 2.2.9 -> 3.0.11
Date: Tue, 29 Dec 2020 14:38:01 +0000
Message-ID: <107869.rc549727767@nixpkgs.nixlore.dev>
In-Reply-To: <107869.patch.4d49cdc0cff2@nixpkgs.nixlore.dev>
References: <107869@nixpkgs.nixlore.dev> <107869.patch.4d49cdc0cff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107869#discussion_r549727767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbclassic/default.nix b/pkgs/development/python-modules/nbclassic/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1as08rdvivsjgi7q65c3mx55c34s7jlqxks25zk3v9knmcb23np6";
> +  };
> +
> +  checkInputs = [ pytest ];
> +  propagatedBuildInputs = [ jupyter_server notebook ];
> +
> +  doCheck = false;

Why are tests disabled if there is a checkPhase?

Also if they are disabled please add a pythonImportsCheck.
