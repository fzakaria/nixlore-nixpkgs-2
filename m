From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.bsuite: Enable more tests
Date: Mon, 25 Jul 2022 09:42:46 +0000
Message-ID: <181827.rc928673337@nixpkgs.nixlore.dev>
In-Reply-To: <181827.patch.af8834b5e08e@nixpkgs.nixlore.dev>
References: <181827@nixpkgs.nixlore.dev> <181827.patch.af8834b5e08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181827#discussion_r928673337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bsuite/default.nix b/pkgs/development/python-modules/bsuite/default.nix
> @@ -20,9 +20,11 @@
>  , trfl
>  , optax
>  , pytestCheckHook
> -, dm-sonnet }:
> +, dm-sonnet
> +, rlax
> +, distrax }:

```suggestion
, distrax
}:
```
