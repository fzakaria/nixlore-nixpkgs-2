From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Fri, 07 Jul 2023 21:06:30 +0000
Message-ID: <241741.rc1256480322@nixpkgs.nixlore.dev>
In-Reply-To: <241741.patch.277aa4934ea6@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.patch.277aa4934ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1256480322
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/zig.section.md b/doc/languages-frameworks/zig.section.md
> @@ -0,0 +1,34 @@
> [...]
> +```
> +
> +## `buildZigPackage` parameters {#buildzigpackage-parameters}
> +
> +All parameters from `stdenv.mkDerivation` function are still supported. The
> +following are specific to `buildZigPackage`:
> +
> +* `zigBuildFlags` ? [ "" ]: All extra build flags needed to build the package.

```suggestion
* `zigBuildFlags`: A list of strings holding the build flags passed to Zig compiler. By default it is empty.
```
