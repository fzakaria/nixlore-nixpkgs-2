From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.pytest-order: init at 0.9.4
Date: Wed, 20 Jan 2021 11:31:56 +0000
Message-ID: <110141.rc560890809@nixpkgs.nixlore.dev>
In-Reply-To: <110141.patch.843b30d38ac7@nixpkgs.nixlore.dev>
References: <110141@nixpkgs.nixlore.dev> <110141.patch.843b30d38ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110141#discussion_r560890809
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-order/default.nix b/pkgs/development/python-modules/pytest-order/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1qd9zfpcbzm43knkg3ap22wssqabc2wn5ynlgg661xg6r6g6iy4k";
> +  };
> +
> +  propagatedBuildInputs = [ pytest ];
> +
> +  meta = {
> +    description = "pytest plugin that allows you to customize the order in which your tests are run";

```suggestion
    description = "Pytest plugin that allows you to customize the order in which your tests are run";
```
https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes
