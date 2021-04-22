From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDartPackage: init, dart-sass: init at 1.26.10
Date: Thu, 22 Apr 2021 19:47:18 +0000
Message-ID: <92814.rc618692650@nixpkgs.nixlore.dev>
In-Reply-To: <92814.patch.3aee7d1ac106@nixpkgs.nixlore.dev>
References: <92814@nixpkgs.nixlore.dev> <92814.patch.3aee7d1ac106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92814#discussion_r618692650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dart.section.md b/doc/languages-frameworks/dart.section.md
> @@ -0,0 +1,130 @@
> [...]
> +
> +Nixpkgs provides the `buildDartPackage` function as a convenience for building
> +Dart projects using the [standard source
> +layout](https://dart.dev/tools/pub/package-layout). For example, see the
> +expression for building `dart-sass`:
> +
> +```nix
> +{ stdenv, fetchFromGitHub, buildDartPackage }:

```suggestion
{ lib, stdenv, fetchFromGitHub, buildDartPackage }:
```
