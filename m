From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.yapf: 0.30.0 -> 0.31.0
Date: Wed, 17 Mar 2021 08:07:26 +0000
Message-ID: <116523.rc595789877@nixpkgs.nixlore.dev>
In-Reply-To: <116523.rc595597077@nixpkgs.nixlore.dev>
References: <116523@nixpkgs.nixlore.dev> <116523.rc595597077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116523#discussion_r595789877
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yapf/default.nix b/pkgs/development/python-modules/yapf/default.nix
> @@ -1,19 +1,56 @@
> [...]
> +    setuptools
> +  ];
> +  checkInputs = [
> +    nose
> +  ];
> +
> +  checkPhase = ''
> +    nosetests

@SuperSandro2000 Can you clarify why the hooks are important here?
