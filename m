From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.hasPkgConfigModules: allow checking multiple pkg-config mods
Date: Tue, 08 Aug 2023 12:28:31 +0000
Message-ID: <247920.rc1287045859@nixpkgs.nixlore.dev>
In-Reply-To: <247920.patch.feabc3db0fa3@nixpkgs.nixlore.dev>
References: <247920@nixpkgs.nixlore.dev> <247920.patch.feabc3db0fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247920#discussion_r1287045859
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/testers.chapter.md b/doc/builders/testers.chapter.md
> @@ -1,17 +1,31 @@
> [...]
> +## `hasPkgConfigModules` {#tester-hasPkgConfigModule}
> 
> -Checks whether a package exposes a certain `pkg-config` module.
> +
> +
> +Checks whether a package exposes a given list of `pkg-config` modules.
> +If the `moduleNames` argument is omitted, `hasPkgConfigModules` will
> +use `meta.pkgConfigModule`.

```suggestion
use `meta.pkgConfigModules`.
```
