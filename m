From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixbench: init at unstable-2023-04-12
Date: Mon, 15 May 2023 01:36:36 +0000
Message-ID: <231127.rc1193252680@nixpkgs.nixlore.dev>
In-Reply-To: <231127.patch.b30ab8f1de88@nixpkgs.nixlore.dev>
References: <231127@nixpkgs.nixlore.dev> <231127.patch.b30ab8f1de88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231127#discussion_r1193252680
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/unixbench/default.nix b/pkgs/development/tools/misc/unixbench/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +, fetchpatch
> +, makeWrapper
> +, pandoc
> +, installShellFiles
> +, perl
> +, xorg
> +, libGL
> +, bash

```suggestion
, runtimeShell
```
replace "/bin/sh"  to  "${runtimeShell}"
