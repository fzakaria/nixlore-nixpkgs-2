From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python39Packages.pymc3: fix
Date: Fri, 04 Mar 2022 11:21:40 +0000
Message-ID: <161947.rc819487605@nixpkgs.nixlore.dev>
In-Reply-To: <161947.rc818000135@nixpkgs.nixlore.dev>
References: <161947@nixpkgs.nixlore.dev> <161947.rc818000135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161947#discussion_r819487605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/theano-pymc/default.nix b/pkgs/development/python-modules/theano-pymc/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    filelock
> +  ];
> +
> +  checkInputs = [
> +    pytest
> +    nose
> +    parameterized
> +  ];

If they never worked we don't need checkInputs. If they break at some point they should be kept.
