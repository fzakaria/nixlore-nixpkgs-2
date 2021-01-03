From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldeep: init at 1.0.9
Date: Sun, 03 Jan 2021 12:24:01 +0000
Message-ID: <108120.rc550998871@nixpkgs.nixlore.dev>
In-Reply-To: <108120.rc550800521@nixpkgs.nixlore.dev>
References: <108120@nixpkgs.nixlore.dev> <108120.rc550800521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108120#discussion_r550998871
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/commandparse/default.nix b/pkgs/development/python-modules/commandparse/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "06mcxc0vs5qdcywalgyx5zm18z4xcsrg5g0wsqqv5qawkrvmvl53";
> +  };
> +
> +  # tests only distributed upstream source, not PyPi
> +  doCheck = false;
> +

Updated
