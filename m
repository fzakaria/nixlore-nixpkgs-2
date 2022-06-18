From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xanmod-kernels: add TT variant as dev
Date: Sat, 18 Jun 2022 16:55:04 +0000
Message-ID: <178165.rc900995562@nixpkgs.nixlore.dev>
In-Reply-To: <178165.patch.2922e8dcf843@nixpkgs.nixlore.dev>
References: <178165@nixpkgs.nixlore.dev> <178165.patch.2922e8dcf843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178165#discussion_r900995562
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
> @@ -83,5 +89,6 @@ let
>  in
>  {
>    stable = xanmodKernelFor stableVariant;
> +  stableTT = xanmodKernelFor stableTTVariant;

```suggestion
  dev = xanmodKernelFor devVariant;
```
