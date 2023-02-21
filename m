From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc/common: add disableGdbPlugin option
Date: Tue, 21 Feb 2023 21:43:28 +0000
Message-ID: <216237.rc1113598143@nixpkgs.nixlore.dev>
In-Reply-To: <216237.patch.24b07fc9e521@nixpkgs.nixlore.dev>
References: <216237@nixpkgs.nixlore.dev> <216237.patch.24b07fc9e521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216237#discussion_r1113598143
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -11,6 +11,7 @@
>  , enableLTO
>  , enableMultilib
>  , enablePlugin
> +, disableGdbPlugin ? !enablePlugin  # "Libcc1 is the GCC cc1 plugin for the GDB debugger"

```suggestion
, disableGdbPlugin ? !enablePlugin
```
