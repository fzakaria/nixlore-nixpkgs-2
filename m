From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kaufkauflist:_2.0.0_=E2=86=92_2.2.0?=
Date: Mon, 22 May 2023 19:52:43 +0000
Message-ID: <231904.rc1200980641@nixpkgs.nixlore.dev>
In-Reply-To: <231904.patch.e9c96e43993b@nixpkgs.nixlore.dev>
References: <231904@nixpkgs.nixlore.dev> <231904.patch.e9c96e43993b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231904#discussion_r1200980641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kaufkauflist/default.nix b/pkgs/applications/misc/kaufkauflist/default.nix
> @@ -3,40 +3,36 @@
> [...]
> -    hash = "sha256-oXrb6n1oD27bHt/zPWP0REQyCyZXI8BB57pdR/q42gY=";
> +    hash = "sha256-a7C4yHTHPhL5/p1/XsrMA0PnbIzer6FShDiwUMOg69Y=";
>    };
>  
> -  npmDepsHash = "sha256-lSnGLK7+ac/wEpAxlpkZS/kgr9F+8WK+nRjCzkrPJt0=";
> +  npmDepsHash = "sha256-uQ4XoaR3JjvPm8EQ2pnDM+x4zjVn4PEHq7BRqVbvFyw=";
>  
>    ESBUILD_BINARY_PATH = "${lib.getExe esbuild'}";

```suggestion
  ESBUILD_BINARY_PATH = lib.getExe esbuild';
```
nit
