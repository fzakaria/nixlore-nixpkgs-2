From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobuilder: 2019_10_07 -> 1.2
Date: Fri, 21 May 2021 20:59:22 +0000
Message-ID: <120963.rc637229535@nixpkgs.nixlore.dev>
In-Reply-To: <120963.patch.110a85fd367e@nixpkgs.nixlore.dev>
References: <120963@nixpkgs.nixlore.dev> <120963.patch.110a85fd367e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120963#discussion_r637229535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/distrobuilder/default.nix b/pkgs/tools/virtualization/distrobuilder/default.nix
> @@ -1,31 +1,52 @@
> [...]
> +  bins = [
> +    coreutils
> +    gnupg
> +    gnutar
> +    squashfsTools
> +    debootstrap
> +  ];
> +  binPath = lib.makeBinPath bins;

```suggestion
```
