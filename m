From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiorecollect: init 1.0.2
Date: Sun, 07 Feb 2021 00:03:26 +0000
Message-ID: <112199.rc571506194@nixpkgs.nixlore.dev>
In-Reply-To: <112199.patch.6a1e9ef1b98e@nixpkgs.nixlore.dev>
References: <112199@nixpkgs.nixlore.dev> <112199.patch.6a1e9ef1b98e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112199#discussion_r571506194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiorecollect/default.nix b/pkgs/development/python-modules/aiorecollect/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  # Ignore the examples as they are prefixed with test_
> +  pytestFlagsArray = [ "--ignore examples/" ];
> +  pythonImportsCheck = [ "aiorecollect" ];
> +
> +  meta = with lib; {
> +    description = " Python library for the Recollect Waste API";

```suggestion
    description = "Python library for the Recollect Waste API";
```
