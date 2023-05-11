From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _9base: init at unstable-2019-09-11
Date: Thu, 11 May 2023 17:44:14 +0000
Message-ID: <214932.rc1191507383@nixpkgs.nixlore.dev>
In-Reply-To: <214932.r1423129723@nixpkgs.nixlore.dev>
References: <214932@nixpkgs.nixlore.dev> <214932.r1423129723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214932#discussion_r1191507383
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/9base/default.nix b/pkgs/tools/system/9base/default.nix
> @@ -0,0 +1,77 @@
> +{ lib
> +, stdenv
> +, fetchgit
> +, pkg-config
> +, patches ? [ ]
> +, enableStatic ? stdenv.hostPlatform.isStatic
> +, buildPackages

```suggestion
, buildPackages
, enableStatic ? stdenv.hostPlatform.isStatic
```
