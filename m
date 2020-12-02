From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyosf: init at 1.0.5
Date: Wed, 02 Dec 2020 06:35:18 +0000
Message-ID: <105618.rc533927812@nixpkgs.nixlore.dev>
In-Reply-To: <105618.rc533861936@nixpkgs.nixlore.dev>
References: <105618@nixpkgs.nixlore.dev> <105618.rc533861936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105618#discussion_r533927812
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyosf/default.nix b/pkgs/development/python-modules/pyosf/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "psychopy";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1fkpmylpcbqa9ky111mz4qr1n8pik49gs7pblbb5qx6b54fzl5k2";
> +  };
> +
> +  preBuild = "export HOME=$TMP";
> +  buildInputs = [ pytestrunner ];

Because the author has put it in `setup_requires` ...
