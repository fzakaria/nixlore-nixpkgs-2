From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] auditwheel: init at 4.0.0
Date: Wed, 12 May 2021 11:34:32 +0000
Message-ID: <122607.rc630959654@nixpkgs.nixlore.dev>
In-Reply-To: <122607.patch.00abc69da3e6@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev> <122607.patch.00abc69da3e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607#discussion_r630959654
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/auditwheel/default.nix b/pkgs/tools/package-management/auditwheel/default.nix
> @@ -1,26 +1,26 @@
> [...]
>  , pyelftools
>  , pytestCheckHook
> -, pythonAtLeast
> +, pythonOlder
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonApplication rec {

```suggestion
python3.pkgs.buildPythonApplication rec {
```
