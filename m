From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/04 better control test env symbols
Date: Fri, 20 Aug 2021 01:36:49 +0000
Message-ID: <125992.rc692596595@nixpkgs.nixlore.dev>
In-Reply-To: <125992.rc690709568@nixpkgs.nixlore.dev>
References: <125992@nixpkgs.nixlore.dev> <125992.rc690709568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125992#discussion_r692596595
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -978,6 +977,37 @@ def subtest(name: str) -> Iterator[None]:
>      return False
>  
>  
> +def _test_symbols() -> Dict[str, Any]:
> +    general_symbols = dict(
> +        os=os,

I guess I just put it there to be able to poke around on the file system... just in case.
