From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nnpdf: init at 4.0.4
Date: Sun, 15 May 2022 16:18:21 +0000
Message-ID: <173156.rc873191942@nixpkgs.nixlore.dev>
In-Reply-To: <173156.patch.ba683b36bae5@nixpkgs.nixlore.dev>
References: <173156@nixpkgs.nixlore.dev> <173156.patch.ba683b36bae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173156#discussion_r873191942
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/validphys2/default.nix b/pkgs/development/python-modules/validphys2/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "validphys2";
> +  version = "4.0";
> +  format = "setuptools";
> +
> +  inherit (nnpdf) src;
> +
> +  prePatch = ''
> +    cd validphys2

```suggestion
  sourceRoot = "${src.name}/validphys2";
```
