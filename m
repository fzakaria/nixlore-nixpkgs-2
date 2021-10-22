From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Fri, 22 Oct 2021 03:37:52 +0000
Message-ID: <142301.rc734212984@nixpkgs.nixlore.dev>
In-Reply-To: <142301.patch.07417042390a@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev> <142301.patch.07417042390a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#discussion_r734212984
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinycss2/default.nix b/pkgs/development/python-modules/tinycss2/default.nix
> @@ -1,44 +1,37 @@
>  { lib
>  , buildPythonPackage
>  , pythonOlder
> -, fetchPypi
> +, fetchFromGitHub
>  , fetchpatch

```suggestion
```
