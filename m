From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xanmod-kernels: add STABLE and EDGE variants
Date: Tue, 22 Mar 2022 11:47:19 +0000
Message-ID: <165257.rc832079152@nixpkgs.nixlore.dev>
In-Reply-To: <165257.patch.bfc55bad14c3@nixpkgs.nixlore.dev>
References: <165257@nixpkgs.nixlore.dev> <165257.patch.bfc55bad14c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165257#discussion_r832079152
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22829,6 +22829,8 @@ with pkgs;
>    # XanMod kernel
>    linuxPackages_xanmod = linuxKernel.packages.linux_xanmod;
>    linux_xanmod = linuxKernel.kernels.linux_xanmod;
> +  linuxPackages_xanmod-latest = linuxKernel.packages.linux_xanmod_latest;

```suggestion
  linuxPackages_xanmod_latest = linuxKernel.packages.linux_xanmod_latest;
```
