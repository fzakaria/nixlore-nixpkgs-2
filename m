From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.yapf: 0.30.0 -> 0.31.0
Date: Tue, 16 Mar 2021 23:42:00 +0000
Message-ID: <116523.rc595613599@nixpkgs.nixlore.dev>
In-Reply-To: <116523.rc595597077@nixpkgs.nixlore.dev>
References: <116523@nixpkgs.nixlore.dev> <116523.rc595597077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116523#discussion_r595613599
X-GitHub-Login: AndersonTorres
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

`Test`? Why not `Check`? I am confused.
