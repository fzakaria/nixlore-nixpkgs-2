From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: add depsBuildHost depsHostTarget
Date: Sun, 23 Apr 2023 23:41:14 +0000
Message-ID: <227502.rc1174672286@nixpkgs.nixlore.dev>
In-Reply-To: <227502.patch.5d9959cd30e5@nixpkgs.nixlore.dev>
References: <227502@nixpkgs.nixlore.dev> <227502.patch.5d9959cd30e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227502#discussion_r1174672286
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -140,7 +142,8 @@ let
>  
>        inherit buildPlatform hostPlatform targetPlatform;
>  
> -      inherit extraNativeBuildInputs extraBuildInputs
> +      inherit extraDepsBuildHost extraDepsHostTarget
> +        extraNativeBuildInputs extraBuildInputs

```suggestion
```
