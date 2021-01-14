From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rizin: init at unstable-2021-01-13
Date: Thu, 14 Jan 2021 06:47:13 +0000
Message-ID: <109305.rc557074815@nixpkgs.nixlore.dev>
In-Reply-To: <109305.patch.09cfcfe2d405@nixpkgs.nixlore.dev>
References: <109305@nixpkgs.nixlore.dev> <109305.patch.09cfcfe2d405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109305#discussion_r557074815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/default.nix b/pkgs/development/tools/analysis/rizin/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      owner = "aquynh";
> +      repo = "capstone";
> +      # version from $sourceRoot/shlr/Makefile
> +      rev = "4.0.2";
> +      sha256 = "0y5g74yjyliciawpn16zhdwya7bd3d7b1cccpcccc2wg8vni1k2w";
> +    };
> +  in ''
> +    mkdir -p build/shlr

```suggestion
    mkdir shlr
```
