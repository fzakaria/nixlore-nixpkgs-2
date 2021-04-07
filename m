From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dtc: add yaml support and enable tests
Date: Wed, 07 Apr 2021 00:33:53 +0000
Message-ID: <118700.rc608263266@nixpkgs.nixlore.dev>
In-Reply-To: <118700.patch.d4b386e000bd@nixpkgs.nixlore.dev>
References: <118700@nixpkgs.nixlore.dev> <118700.patch.d4b386e000bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118700#discussion_r608263266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dtc/default.nix b/pkgs/development/compilers/dtc/default.nix
> @@ -1,5 +1,5 @@
>  { stdenv, lib, fetchgit, flex, bison, pkg-config, which
> -, pythonSupport ? false, python ? null, swig
> +, pythonSupport ? false, python ? null, swig, libyaml
>  }:
>  
>  assert pythonSupport -> python != null;

```suggestion
, pythonSupport ? false, python, swig, libyaml
}:
```
