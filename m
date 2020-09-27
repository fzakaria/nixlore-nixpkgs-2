From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.datatable: 0.10.1 -> 0.11.0, fix build
Date: Sun, 27 Sep 2020 15:23:01 +0000
Message-ID: <98688.rc495583698@nixpkgs.nixlore.dev>
In-Reply-To: <98688.patch.33f1c60829a8@nixpkgs.nixlore.dev>
References: <98688@nixpkgs.nixlore.dev> <98688.patch.33f1c60829a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98688#discussion_r495583698
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datatable/default.nix b/pkgs/development/python-modules/datatable/default.nix
> @@ -1,45 +1,59 @@
> [...]
> +, pipInstallHook, writeText
>  , blessed
>  , docutils
>  , libcxx
> -, libcxxabi
>  , llvm
> -, openmp
>  , pytest

```suggestion
, pytestCheckHook
```
