From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.deal: init at 4.23.3
Date: Sun, 15 May 2022 12:22:50 +0000
Message-ID: <173141.rc873161308@nixpkgs.nixlore.dev>
In-Reply-To: <173141.patch.55c1e633aa3e@nixpkgs.nixlore.dev>
References: <173141@nixpkgs.nixlore.dev> <173141.patch.55c1e633aa3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173141#discussion_r873161308
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vaa/default.nix b/pkgs/development/python-modules/vaa/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    rev = "refs/tags/v.${version}";
> +    hash = "sha256-24GTTJSZ55ejyHoWP1/S3DLTKvOolAJr9UhWoOm84CU=";
> +  };
> +
> +  nativeBuildInputs = [
> +    flit
> +  ];
> +

```suggestion
```
Same thing at a few other spots.
