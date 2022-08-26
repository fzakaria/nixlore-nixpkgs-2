From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ldc: bump; dmd: bump, fix on Darwin, cleanup
Date: Fri, 26 Aug 2022 21:21:18 +0000
Message-ID: <185507.rc956454619@nixpkgs.nixlore.dev>
In-Reply-To: <185507.rc956422807@nixpkgs.nixlore.dev>
References: <185507@nixpkgs.nixlore.dev> <185507.rc956422807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185507#discussion_r956454619
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -1,25 +1,43 @@
> [...]
> +, tzdata
> +, gdb
> +, Foundation
> +, callPackage
> +, targetPackages
> +, fetchpatch
> +, bash
> +, installShellFiles

Since there is an autoformatter tool, that to some extent means it's an official style recommendation. So the style change is warranted.

This is one of the reasons I hate autoformatters :).
