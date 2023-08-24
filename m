From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcifpp: 5.1.0.1 -> 5.1.2
Date: Thu, 24 Aug 2023 13:24:50 +0000
Message-ID: <249716.rc1304321021@nixpkgs.nixlore.dev>
In-Reply-To: <249716.patch.046550242fc6@nixpkgs.nixlore.dev>
References: <249716@nixpkgs.nixlore.dev> <249716.patch.046550242fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249716#discussion_r1304321021
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcifpp/default.nix b/pkgs/development/libraries/libcifpp/default.nix
> @@ -3,30 +3,21 @@
> [...]
>      owner = "PDB-REDO";
>      repo = "libcifpp";
>      rev = "refs/tags/v${finalAttrs.version}";
> -    hash = "sha256-fAH7FIgJuitPUoacLnLs8uf9di5iM0c/2WHZqVjJOUE=";
> +    hash = "sha256-wx5D0kNKetgc/8LFAgNxTAwni+lJb2rajsxh0AASpeY=";
>    };
>  
> -  patches = [

note that this removes the patch from the version 5.0.8 that is used for dssp. If that's fine then the PR looks good to me.
