From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.portalocker: 1.7.0 -> 2.3.0
Date: Mon, 28 Jun 2021 22:18:55 +0000
Message-ID: <128562.rc660152340@nixpkgs.nixlore.dev>
In-Reply-To: <128562.patch.300fef712183@nixpkgs.nixlore.dev>
References: <128562@nixpkgs.nixlore.dev> <128562.patch.300fef712183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128562#discussion_r660152340
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/portalocker/default.nix b/pkgs/development/python-modules/portalocker/default.nix
> @@ -1,34 +1,31 @@
> [...]
> -      excludes = [ "pytest.ini" ];
> -    })
> +  propagatedBuildInputs = [
> +    redis
>    ];
>  
>    checkInputs = [
>      sphinx

```suggestion
```
