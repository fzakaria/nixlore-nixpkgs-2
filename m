From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xanmod-kernels: add TT variant as dev
Date: Sat, 18 Jun 2022 16:55:31 +0000
Message-ID: <178165.rc900995614@nixpkgs.nixlore.dev>
In-Reply-To: <178165.patch.043dce77dca3@nixpkgs.nixlore.dev>
References: <178165@nixpkgs.nixlore.dev> <178165.patch.043dce77dca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178165#discussion_r900995614
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -561,6 +568,7 @@ in {
>      linux_zen = recurseIntoAttrs (packagesFor kernels.linux_zen);
>      linux_lqx = recurseIntoAttrs (packagesFor kernels.linux_lqx);
>      linux_xanmod = recurseIntoAttrs (packagesFor kernels.linux_xanmod);
> +    linux_xanmod_tt = recurseIntoAttrs (packagesFor kernels.linux_xanmod_tt);

```suggestion
    linux_xanmod_dev = recurseIntoAttrs (packagesFor kernels.linux_xanmod_dev);
```
