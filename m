From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.pytest-order: init at 0.9.4
Date: Wed, 27 Jan 2021 21:25:34 +0000
Message-ID: <110141.rc565644771@nixpkgs.nixlore.dev>
In-Reply-To: <110141.patch.843b30d38ac7@nixpkgs.nixlore.dev>
References: <110141@nixpkgs.nixlore.dev> <110141.patch.843b30d38ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110141#discussion_r565644771
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-order/default.nix b/pkgs/development/python-modules/pytest-order/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "0.9.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0b7i8z6rywnkb3skyg8bnfqgkjrwvkn64b4q07wfl1q7x65ksd26";
> +  };
> +
> +  checkPhase = false;

```suggestion
```
