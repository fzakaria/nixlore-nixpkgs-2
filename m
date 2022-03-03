From: "nidnidnidnid" <nidnidnidnid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python39Packages.pymc3: fix
Date: Thu, 03 Mar 2022 09:51:25 +0000
Message-ID: <161947.rc818486982@nixpkgs.nixlore.dev>
In-Reply-To: <161947.rc818000135@nixpkgs.nixlore.dev>
References: <161947@nixpkgs.nixlore.dev> <161947.rc818000135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161947#discussion_r818486982
X-GitHub-Login: nidnidnidnid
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

I don't really know if I should remove them either, many other packages don't run tests but, still have the `CheckInputs`. But I don't know if its's an artifact or what should be done
