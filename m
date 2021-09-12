From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.mizani: init at 0.7.3
Date: Sun, 12 Sep 2021 18:52:01 +0000
Message-ID: <137458.rc706878171@nixpkgs.nixlore.dev>
In-Reply-To: <137458.rc706778329@nixpkgs.nixlore.dev>
References: <137458@nixpkgs.nixlore.dev> <137458.rc706778329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137458#discussion_r706878171
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "04r53dp5jbklv8l9ncgc5wiq0gx25y73h65gmmbbfkxwgsl3w78l";
> +  };
> +
> +  propagatedBuildInputs = [ matplotlib palettable pandas ];
> +
> +  checkInputs = [ pytest-cov pytestCheckHook ];

Done in https://github.com/NixOS/nixpkgs/pull/137458/commits/7dae4c8f28e2616823a6edd826e47128afa526f3.
