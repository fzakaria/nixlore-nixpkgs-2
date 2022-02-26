From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rbfopt: init at 4.2.3
Date: Sat, 26 Feb 2022 08:47:44 +0000
Message-ID: <161892.rc815287442@nixpkgs.nixlore.dev>
In-Reply-To: <161892.patch.75dc37e99a20@nixpkgs.nixlore.dev>
References: <161892@nixpkgs.nixlore.dev> <161892.patch.75dc37e99a20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161892#discussion_r815287442
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rbfopt/default.nix b/pkgs/development/python-modules/rbfopt/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/coin-or/rbfopt";
> +    description = "A Python library for black-box optimization (also known as derivative-free optimization)";
> +    maintainers = with maintainers; [ aanderse ];
> +    # https://github.com/coin-or/rbfopt/blob/master/LICENSE
> +    license = licenses.free;

The license looks like BSD3-clause license.

```suggestion
    license = licenses.bsd3;
```
