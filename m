From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.persistent-sqlite: disable tests
Date: Sun, 12 Feb 2023 22:35:06 +0000
Message-ID: <216007.rc1103888103@nixpkgs.nixlore.dev>
In-Reply-To: <216007.patch.a003cf0367cd@nixpkgs.nixlore.dev>
References: <216007@nixpkgs.nixlore.dev> <216007.patch.a003cf0367cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216007#discussion_r1103888103
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1144,6 +1144,9 @@ self: super: {
>        })
>        super.persistent-postgresql;
>  
> +  # Test suite requires a later version of persistent-test which depends on persistent 2.14

This PR LGTM.

Maybe also link to the discussion on stackage:

```suggestion
  # Test suite requires a later version of persistent-test which depends on persistent 2.14
  # https://github.com/commercialhaskell/stackage/issues/6884
```
