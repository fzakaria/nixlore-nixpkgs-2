From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter 2.0.3 -> 2.2.1
Date: Thu, 03 Jun 2021 17:13:24 +0000
Message-ID: <125488.rc644982582@nixpkgs.nixlore.dev>
In-Reply-To: <125488.patch.d05d2113bbd3@nixpkgs.nixlore.dev>
References: <125488@nixpkgs.nixlore.dev> <125488.patch.d05d2113bbd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125488#discussion_r644982582
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/patches/move-cache.patch b/pkgs/development/compilers/flutter/patches/move-cache.patch
> @@ -1,24 +1,24 @@
> [...]
>  +++ b/packages/flutter_tools/lib/src/asset.dart
> -@@ -5,6 +5,7 @@
> +@@ -7,6 +7,7 @@
>   import 'package:meta/meta.dart';
>   import 'package:package_config/package_config.dart';
>   
> -+import 'base/common.dart';
> ++import 'base/common.dart'

```suggestion
+import 'base/common.dart';
```
