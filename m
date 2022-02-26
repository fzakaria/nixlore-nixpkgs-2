From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rbfopt: init at 4.2.3
Date: Sat, 26 Feb 2022 08:47:40 +0000
Message-ID: <161892.rc815287436@nixpkgs.nixlore.dev>
In-Reply-To: <161892.patch.75dc37e99a20@nixpkgs.nixlore.dev>
References: <161892@nixpkgs.nixlore.dev> <161892.patch.75dc37e99a20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161892#discussion_r815287436
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rbfopt/default.nix b/pkgs/development/python-modules/rbfopt/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  checkInputs = [
> +    nose2
> +  ];
> +
> +  # relies on external tools (binaries from the bomin and ipopt projects) not currently available in nixpkgs
> +  # see https://github.com/NixOS/nixpkgs/issues/161858
> +  doCheck = false;

Please add `pythonImportsCheck`.
