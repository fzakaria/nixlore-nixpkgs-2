From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.gudhi: init + several dependencies
Date: Fri, 20 Aug 2021 10:32:52 +0000
Message-ID: <133539.rc692844547@nixpkgs.nixlore.dev>
In-Reply-To: <133539.patch.8c01dd2ca07c@nixpkgs.nixlore.dev>
References: <133539@nixpkgs.nixlore.dev> <133539.patch.8c01dd2ca07c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133539#discussion_r692844547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymanopt/default.nix b/pkgs/development/python-modules/pymanopt/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    owner = pname;
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0zk775v281375sangc5qkwrkb8yc9wx1g8b1917s4s8wszzkp8k6";
> +  };
> +
> +  propagatedBuildInputs = [ numpy scipy ];
> +  checkInputs = [ nose2 autograd pytestCheckHook ];

If the tests use nose you need to overwrite checkPhase.
