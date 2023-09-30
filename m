From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.walrus: init at 0.9.3
Date: Sat, 30 Sep 2023 15:54:19 +0000
Message-ID: <257655.rc1341977646@nixpkgs.nixlore.dev>
In-Reply-To: <257655.rc1340248529@nixpkgs.nixlore.dev>
References: <257655@nixpkgs.nixlore.dev> <257655.rc1340248529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257655#discussion_r1341977646
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/walrus/default.nix b/pkgs/development/python-modules/walrus/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    redis
> +  ];
> +
> +  # requires redis instance running
> +  doCheck = false;

Fantastic, I love it!
