From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.woodblock: init at 0.1.7
Date: Wed, 21 Apr 2021 00:30:00 +0000
Message-ID: <120003.rc617121597@nixpkgs.nixlore.dev>
In-Reply-To: <120003.patch.1e93e6097058@nixpkgs.nixlore.dev>
References: <120003@nixpkgs.nixlore.dev> <120003.patch.1e93e6097058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120003#discussion_r617121597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/multimethod/default.nix b/pkgs/development/python-modules/multimethod/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "b9c6f85ecf187f14a3951fff319643e1fac3086d757dec64f2469e1fd136b65d";
> +  };
> +
> +  checkInputs = [
> +    pytest
> +    pytest-cov
> +  ];
> +

```suggestion

  pythonImportsCheck = [ "multimethod" ];

```
