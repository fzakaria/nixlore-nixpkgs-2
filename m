From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymyq: 2.0.14 -> 3.0.0
Date: Sat, 06 Feb 2021 15:55:12 +0000
Message-ID: <112084.rc571451195@nixpkgs.nixlore.dev>
In-Reply-To: <112084.patch.a40669d3f6b5@nixpkgs.nixlore.dev>
References: <112084@nixpkgs.nixlore.dev> <112084.patch.a40669d3f6b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112084#discussion_r571451195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymyq/default.nix b/pkgs/development/python-modules/pymyq/default.nix
> @@ -2,25 +2,29 @@
> [...]
> -    sha256 = "18825b9c6qk4zcvva79hpg6098z4zqxyapnqmjsli23npw0zh67w";
> +    sha256 = "sha256-uCXgJxMy5gZQBvhHnmfev/rfJXOjhLqZdOrn8SetUT0=";
>    };
>  
>    propagatedBuildInputs = [
>      aiodns
>      aiohttp
>      async-timeout

```suggestion
    aiohttp
```

According to their setup.py and requirements.txt combined. Not sure if this is complete.
