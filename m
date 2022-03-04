From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python39Packages.pymc3: fix
Date: Fri, 04 Mar 2022 11:21:53 +0000
Message-ID: <161947.rc819487745@nixpkgs.nixlore.dev>
In-Reply-To: <161947.patch.dd24ce20a29e@nixpkgs.nixlore.dev>
References: <161947@nixpkgs.nixlore.dev> <161947.patch.dd24ce20a29e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161947#discussion_r819487745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10972,4 +10972,6 @@ in {
>    zwave-js-server-python = callPackage ../development/python-modules/zwave-js-server-python { };
>  
>    zxcvbn = callPackage ../development/python-modules/zxcvbn { };
> +
> +  theano-pymc = callPackage ../development/python-modules/theano-pymc { };

Please sort this entry.
