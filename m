From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] portmod: init at 2.0_beta7
Date: Tue, 13 Oct 2020 15:42:42 +0000
Message-ID: <98093.rc504058854@nixpkgs.nixlore.dev>
In-Reply-To: <98093.patch.1c8204e0fa75@nixpkgs.nixlore.dev>
References: <98093@nixpkgs.nixlore.dev> <98093.patch.1c8204e0fa75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98093#discussion_r504058854
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-sat/default.nix b/pkgs/development/python-modules/python-sat/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +	pname = "python-sat";
> +  version = "0.1.6.dev6";
> +
> +  src = fetchFromGitHub {
> +		owner = "pysathq";
> +		repo = "pysat";
> +		rev = version;
> +    sha256 = "3hgZG9emcjWYrIUOoYHH2ktDAu6/o8frPdz/PTHsk70=";

Same argument as jonringer's regarding base32.
