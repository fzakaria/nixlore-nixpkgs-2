From: "pathway27" <pathway27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bigeye-cli: init at 0.3.42
Date: Thu, 14 Sep 2023 02:49:49 +0000
Message-ID: <255043.c1718674615@nixpkgs.nixlore.dev>
In-Reply-To: <255043@nixpkgs.nixlore.dev>
References: <255043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255043#issuecomment-1718674615
X-GitHub-Login: pathway27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume bigeye-cli is incompatible with pydantic-yaml v1. You can use `packageOverrides` to use v0.

Tried it still getting same error:

```
    from pydantic_yaml import YamlModelMixin
ImportError: cannot import name 'YamlModelMixin' from 'pydantic_yaml' (/nix/store/phm85h1ypm3fsz1zlrm0imhzvb56gbbl-python3.10-pydantic-yaml-0.8.1/lib/python3.10/site-packages/pydantic_yaml/__init__.py)
```

> One commit per package and one for adding yourself to the maintainer list.

Will do a clean rebase after I get it to work.
