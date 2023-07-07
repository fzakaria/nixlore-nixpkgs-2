From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: add wrapper
Date: Fri, 07 Jul 2023 03:55:21 +0000
Message-ID: <240639.rc1255216970@nixpkgs.nixlore.dev>
In-Reply-To: <240639.patch.dd9849546b37@nixpkgs.nixlore.dev>
References: <240639@nixpkgs.nixlore.dev> <240639.patch.dd9849546b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240639#discussion_r1255216970
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -4,35 +4,19 @@
> [...]
>  , installShellFiles
>  , nixosTests
>  , gitUpdater
>  }:
>  
>  buildGoModule rec {
> -  pname = "lxd";
> +  pname = "lxd-unwrapped";

I'd use `lxd`, because it's used by Repology and r-ryantm
```suggestion
  pname = "lxd";
```
