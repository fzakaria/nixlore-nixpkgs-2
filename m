From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Thu, 04 Aug 2022 08:37:51 +0000
Message-ID: <183099.rc937508853@nixpkgs.nixlore.dev>
In-Reply-To: <183099.rc937153745@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.rc937153745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r937508853
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argparse_addons/default.nix b/pkgs/development/python-modules/argparse_addons/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "0.8.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-uwiBB5RNM56NLnCnYwXd41FUTixb3rrxwttWrS5tzeg=";
> +  };
> +
> +  pythonImportsCheck = [ "argparse_addons" ];

Yes, it runs the tests automatically as part of setuptoolsCheckPhase.
