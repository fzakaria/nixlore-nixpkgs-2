From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add txredisapi to matrix-synapse dependencies
Date: Sat, 26 Jun 2021 16:33:20 +0000
Message-ID: <128048.rc659190092@nixpkgs.nixlore.dev>
In-Reply-To: <128048.rc659187332@nixpkgs.nixlore.dev>
References: <128048@nixpkgs.nixlore.dev> <128048.rc659187332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128048#discussion_r659190092
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txredisapi/default.nix b/pkgs/development/python-modules/txredisapi/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "txredisapi";
> +    rev = "1.4.7";
> +    sha256 = "1f7j3c5l7jcfphvsk7nqmgyb4jaydbzq081m555kw0f9xxak0pgq";
> +  };
> +
> +  propagatedBuildInputs = [ six twisted ];
> +
> +  doCheck = false;

Oh, okay. In the future maybe you could say something like "You should add a comment explaining why the tests are disabled", thank you though
