From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytmdl: 2021.06.26 -> 2021.08.01
Date: Sun, 29 Aug 2021 20:16:19 +0000
Message-ID: <136082.rc698065335@nixpkgs.nixlore.dev>
In-Reply-To: <136082.patch.87e41eca9c24@nixpkgs.nixlore.dev>
References: <136082@nixpkgs.nixlore.dev> <136082.patch.87e41eca9c24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136082#discussion_r698065335
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/youtube-search-python/default.nix b/pkgs/development/python-modules/youtube-search-python/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "7f93d9ecfd9b965dc93782d8174b1c1888f8900e2a303254037ba34e1d0ebed4";
> +  };
> +
> +  propagatedBuildInputs = [ httpx ];
> +

Adding `doCheck = false;` would make `nixpkgs-hammering` happier.
