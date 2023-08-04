From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.moderngl-window: 2.4.2 -> 2.4.4
Date: Fri, 04 Aug 2023 16:44:50 +0000
Message-ID: <245046.rc1284646333@nixpkgs.nixlore.dev>
In-Reply-To: <245046.patch.d6a8f303ef33@nixpkgs.nixlore.dev>
References: <245046@nixpkgs.nixlore.dev> <245046.patch.d6a8f303ef33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245046#discussion_r1284646333
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moderngl_window/default.nix b/pkgs/development/python-modules/moderngl_window/default.nix
> @@ -1,4 +1,5 @@
> -{ lib
> +{ stdenv

```suggestion
{ stdenvNoCC
```

we don't need a c-compiler so we can use stdenv-NoCCompiler.
