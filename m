From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bigeye-cli: init at 0.3.42
Date: Thu, 14 Sep 2023 01:46:34 +0000
Message-ID: <255043.c1718621328@nixpkgs.nixlore.dev>
In-Reply-To: <255043@nixpkgs.nixlore.dev>
References: <255043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255043#issuecomment-1718621328
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried some things and getting this now even though I added this package?
> 
> ```
>     from pydantic_yaml import YamlModelMixin
> ImportError: cannot import name 'YamlModelMixin' from 'pydantic_yaml' (/nix/store/gb0p1n2j7sl8i7kh1kg880p8f6gawa3s-python3.10-pydantic_yaml-0.8.0/lib/python3.10/site-packages/pydantic_yaml/__init__.py)
> ```

I assume bigeye-cli is incompatible with pydantic-yaml v1. You can use `packageOverrides` to use v0.
