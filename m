From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages: fix some cross compilation
Date: Tue, 14 Jun 2022 06:17:12 +0000
Message-ID: <177591.rc896414197@nixpkgs.nixlore.dev>
In-Reply-To: <177591.rc896410466@nixpkgs.nixlore.dev>
References: <177591@nixpkgs.nixlore.dev> <177591.rc896410466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177591#discussion_r896414197
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libversion/default.nix b/pkgs/development/python-modules/libversion/default.nix
> @@ -28,6 +34,15 @@ buildPythonPackage rec {
>      libversion
>    ];
>  
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  preCheck = ''

I'm not sure tbh but I'm more comfortable with doing that after installation.
