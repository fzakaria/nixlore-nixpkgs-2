From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11: Source startup files for various shells
Date: Thu, 25 Aug 2022 20:55:27 +0000
Message-ID: <187620.rc955415758@nixpkgs.nixlore.dev>
In-Reply-To: <187620.patch.f7a252eaf0ce@nixpkgs.nixlore.dev>
References: <187620@nixpkgs.nixlore.dev> <187620.patch.f7a252eaf0ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187620#discussion_r955415758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -184,6 +184,7 @@ rec {
>            then builtins.unsafeGetAttrPos "description" meta
>            else builtins.unsafeGetAttrPos "testScript" t)
>      , extraPythonPackages ? (_ : [])
> +    ,...
>      } @ t:

```suggestion
    , ...
    }@t:
```
