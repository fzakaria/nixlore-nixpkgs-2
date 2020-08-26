From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jinja2: fix dependencies
Date: Wed, 26 Aug 2020 16:59:57 +0000
Message-ID: <96385.rc477451370@nixpkgs.nixlore.dev>
In-Reply-To: <96385.patch.9b6484f59459@nixpkgs.nixlore.dev>
References: <96385@nixpkgs.nixlore.dev> <96385.patch.9b6484f59459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96385#discussion_r477451370
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2/default.nix b/pkgs/development/python-modules/jinja2/default.nix
> @@ -3,7 +3,8 @@
>  , isPy3k
>  , fetchPypi
>  , pytest
> -, markupsafe }:
> +, markupsafe
> +, setuptools }:

to help with future diffs
```suggestion
, setuptools
}:
```
