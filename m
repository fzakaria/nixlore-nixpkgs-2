From: "noughtmare" <noughtmare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.4.4 -> 7.10.0
Date: Wed, 14 Jul 2021 18:56:37 +0000
Message-ID: <128145.rc669872994@nixpkgs.nixlore.dev>
In-Reply-To: <128145.rc659191365@nixpkgs.nixlore.dev>
References: <128145@nixpkgs.nixlore.dev> <128145.rc659191365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128145#discussion_r669872994
X-GitHub-Login: noughtmare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/webargs/5.nix b/pkgs/development/python-modules/webargs/5.nix
> @@ -0,0 +1,24 @@
> [...]
> +    inherit pname version;
> +    sha256 = "16pjzc265yx579ijz5scffyfd1vsmi87fdcgnzaj2by6w2i445l7";
> +  };
> +
> +  buildInputs = [ pytest webtest ];
> +  propagatedBuildInputs = [ marshmallow ];
> +
> +  doCheck = false;

There are no tests in the pypi archive. Should we get them from GitHub or is that a good enough reason to set `doCheck = false`?
