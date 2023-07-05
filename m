From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.cliff: 4.2.0 -> 4.3.0
Date: Wed, 05 Jul 2023 11:57:19 +0000
Message-ID: <241637.rc1253000212@nixpkgs.nixlore.dev>
In-Reply-To: <241637.patch.d5c1ca40999f@nixpkgs.nixlore.dev>
References: <241637@nixpkgs.nixlore.dev> <241637.patch.d5c1ca40999f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241637#discussion_r1253000212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cliff/default.nix b/pkgs/development/python-modules/cliff/default.nix
> @@ -1,27 +1,31 @@
> [...]
> +, stevedore
>  }:
>  
>  buildPythonPackage rec {
>    pname = "cliff";
> -  version = "4.2.0";
> +  version = "4.3.0";
> +  format = "setuptools";

Whut!?

```
pythonOutputDistPhase
Executing pythonOutputDistPhase
The build contains no ./dist directory.
If this project is not setuptools-based, pass
  format = "other";
to buildPythonApplication/buildPythonPackage or another appropriate value as described here:
  https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-function
```

https://github.com/openstack/cliff/tree/4.3.0
