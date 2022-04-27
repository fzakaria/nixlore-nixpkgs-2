From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.limits: enable tests
Date: Wed, 27 Apr 2022 16:09:41 +0000
Message-ID: <170334.rc859984890@nixpkgs.nixlore.dev>
In-Reply-To: <170334.patch.1c4be4e27174@nixpkgs.nixlore.dev>
References: <170334@nixpkgs.nixlore.dev> <170334.patch.1c4be4e27174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170334#discussion_r859984890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/limits/default.nix b/pkgs/development/python-modules/limits/default.nix
> @@ -1,21 +1,69 @@
> [...]
>    };
>  
> -  propagatedBuildInputs = [ six ];
> +  propagatedBuildInputs = [
> +    setuptools
> +    redis
> +    pymemcache
> +    pymongo

```suggestion
```

I don't think they are required all the time and keeping dependency low is good.
