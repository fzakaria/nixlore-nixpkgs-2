From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.importlab: init at 0.7
Date: Thu, 27 Jan 2022 15:48:13 +0000
Message-ID: <156710.rc793745112@nixpkgs.nixlore.dev>
In-Reply-To: <156710.rc791753077@nixpkgs.nixlore.dev>
References: <156710@nixpkgs.nixlore.dev> <156710.rc791753077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156710#discussion_r793745112
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/importlab/default.nix b/pkgs/development/python-modules/importlab/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "importlab";
> +    rev = "676d17cd41ac68de6ebb48fb71780ad6110c4ae3";
> +    sha256 = "sha256-O8y1c65NQ+19BnGnUnWrA0jYUqF+726CFAcWzHFOiHE=";
> +  };
> +
> +  propagatedBuildInputs = [ networkx ];
> +
> +  checkInputs = [ python27 ];

@fabaff 
Yes, I excluded `tests/test_parsepy.py` which requires Python 2.
