From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrok: support most of the arches
Date: Tue, 13 Jun 2023 09:48:57 +0000
Message-ID: <236581.rc1227852601@nixpkgs.nixlore.dev>
In-Reply-To: <236581.patch.ac0251f87375@nixpkgs.nixlore.dev>
References: <236581@nixpkgs.nixlore.dev> <236581.patch.ac0251f87375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236581#discussion_r1227852601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zrok/default.nix b/pkgs/tools/networking/zrok/default.nix
> @@ -1,15 +1,37 @@
> [...]
> +    inherit sha256;
>    };
> 
> +  updateScript = ./update.sh;
> +
>    installPhase = let
>      interpreter = "$(< \"$NIX_CC/nix-support/dynamic-linker\")";
>    in ''

```
building '/nix/store/sgi21wc87b1n455zfi9dgm41pmlkfaiq-zrok-0.3.6.drv'...
unpacking sources
unpacking source archive /nix/store/gyfwhj5ma0dz61fsbmkmzv89s20y2jrx-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
no Makefile or custom buildPhase, doing nothing
installing
/nix/store/r46ydv8hlmx68nnclchjbgq0gjv6nr9n-stdenv-darwin/setup: line 1610: patchelf: command not found
error: builder for '/nix/store/sgi21wc87b1n455zfi9dgm41pmlkfaiq-zrok-0.3.6.drv' failed with exit code 127;
```
