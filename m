From: "NULLx76" <NULLx76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: init at unstable-2022-08-23
Date: Tue, 25 Oct 2022 10:24:50 +0000
Message-ID: <191058.rc1004292523@nixpkgs.nixlore.dev>
In-Reply-To: <191058.patch.c03626c2e347@nixpkgs.nixlore.dev>
References: <191058@nixpkgs.nixlore.dev> <191058.patch.c03626c2e347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191058#discussion_r1004292523
X-GitHub-Login: NULLx76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/catppuccin-cursors/default.nix b/pkgs/data/icons/catppuccin-cursors/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    owner = "catppuccin";
> +    repo = "cursors";
> +    rev = "3d3023606939471c45cff7b643bffc5d5d4ff29c";
> +    sha256 = "1z9cjxxsj3vrmhsw1k05b31zmncz1ksaswc4r1k3vd2mmpigq1nk";
> +  };
> +
> +  outputs = variants
> +    ++ [ "out" ]; # dummy "out" output to prevent breakage

```suggestion
  outputs = variants ++ [ "out" ]; # dummy "out" output to prevent breakage
```
