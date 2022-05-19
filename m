From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.deal: init at 4.23.3
Date: Thu, 19 May 2022 17:02:30 +0000
Message-ID: <173141.rc877307421@nixpkgs.nixlore.dev>
In-Reply-To: <173141.patch.db7e12a2b2d0@nixpkgs.nixlore.dev>
References: <173141@nixpkgs.nixlore.dev> <173141.patch.db7e12a2b2d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173141#discussion_r877307421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deal/default.nix b/pkgs/development/python-modules/deal/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    # needs internet access
> +    "tests/test_runtime/test_offline.py"
> +  ];
> +
> +  pythonImportsCheck = [ "deal" ];
> +
> +  meta = with lib; {
> +    description = "A Python library for design by contract (DbC) and checking values, exceptions, and side-effects";

```suggestion
    description = "Library for design by contract (DbC) and checking values, exceptions, and side-effects";
```
