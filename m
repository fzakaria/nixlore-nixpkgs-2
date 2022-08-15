From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Mon, 15 Aug 2022 12:49:45 +0000
Message-ID: <175649.rc945689966@nixpkgs.nixlore.dev>
In-Reply-To: <175649.patch.734d7df2351a@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.patch.734d7df2351a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r945689966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -154,8 +154,15 @@ let
> [...]
> +# but for anything complex, be prepared to debug if enabling.
> +, __structuredAttrs ? false
> +
> +, env ? { }
> +
>  , ... } @ attrs:
>  
> +

```suggestion
```
