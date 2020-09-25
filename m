From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] portmod: init at 2.0_beta7
Date: Fri, 25 Sep 2020 11:00:41 +0000
Message-ID: <98093.rc494911806@nixpkgs.nixlore.dev>
In-Reply-To: <98093.rc492173449@nixpkgs.nixlore.dev>
References: <98093@nixpkgs.nixlore.dev> <98093.rc492173449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98093#discussion_r494911806
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-sat/default.nix b/pkgs/development/python-modules/python-sat/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +		inherit pname version;
> +    sha256 = "7v8IP0JK3Xjmf4uuY/Z25aRINU15A2H0hNGFI8E5Or0=";
> +  };
> +
> +	propagatedBuildInputs = [ six pypblib ];
> +
> +	doCheck = false; # test are interactive

tests weren't included on pypi, but they were on github
