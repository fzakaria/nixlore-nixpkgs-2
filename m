From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Sun, 13 Nov 2022 17:25:19 +0000
Message-ID: <201027.rc1020937732@nixpkgs.nixlore.dev>
In-Reply-To: <201027.patch.552e3fe49817@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev> <201027.patch.552e3fe49817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#discussion_r1020937732
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -3,35 +3,51 @@
>  , patches
>  , dart
>  , src
> +, supportsLinuxDesktop ? true

```suggestion
, supportsLinuxDesktop ? stdenv.isLinux
```
