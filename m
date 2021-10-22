From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Fri, 22 Oct 2021 18:27:17 +0000
Message-ID: <142301.rc734759969@nixpkgs.nixlore.dev>
In-Reply-To: <142301.patch.de986b35fa9a@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev> <142301.patch.de986b35fa9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#discussion_r734759969
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argon2_cffi/default.nix b/pkgs/development/python-modules/argon2_cffi/default.nix
> @@ -8,19 +8,26 @@
>  , fetchPypi
>  , isPy3k
>  , lib
> +, stdenv
> +, llvmPackages_12

```suggestion
```
