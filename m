From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.deal: init at 4.23.3
Date: Sun, 15 May 2022 12:21:20 +0000
Message-ID: <173141.rc873161125@nixpkgs.nixlore.dev>
In-Reply-To: <173141.patch.db7e12a2b2d0@nixpkgs.nixlore.dev>
References: <173141@nixpkgs.nixlore.dev> <173141.patch.db7e12a2b2d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173141#discussion_r873161125
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deal/default.nix b/pkgs/development/python-modules/deal/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-duFxe2KSQQb7HB5KrrE32xzTb6QkQcrQssiuXLKao50=";
> +  };
> +
> +  preCheck = ''
> +    # don't do coverage
> +    substituteInPlace pyproject.toml \
> +    --replace "\"--cov-fail-under=100\"," "" \

```suggestion
      --replace "\"--cov-fail-under=100\"," "" \
```
