From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.importlab: init at 0.7
Date: Tue, 25 Jan 2022 14:13:52 +0000
Message-ID: <156710.rc791753077@nixpkgs.nixlore.dev>
In-Reply-To: <156710.patch.232ed4a4d174@nixpkgs.nixlore.dev>
References: <156710@nixpkgs.nixlore.dev> <156710.patch.232ed4a4d174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156710#discussion_r791753077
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

importlab requires Python2.7 to run tests.
