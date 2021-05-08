From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiopg: init at 1.2.1
Date: Sat, 08 May 2021 18:50:50 +0000
Message-ID: <121593.rc628783464@nixpkgs.nixlore.dev>
In-Reply-To: <121593.rc625288176@nixpkgs.nixlore.dev>
References: <121593@nixpkgs.nixlore.dev> <121593.rc625288176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121593#discussion_r628783464
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiopg/default.nix b/pkgs/development/python-modules/aiopg/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  propagatedBuildInputs = [
> +    async-timeout
> +    psycopg2
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "psycopg2-binary>=2.8.4" "psycopg2>=2.8.4"

Make sense, thanks.
