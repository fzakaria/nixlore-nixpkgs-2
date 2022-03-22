From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xanmod-kernels: add STABLE and EDGE variants
Date: Tue, 22 Mar 2022 11:48:42 +0000
Message-ID: <165257.rc832080206@nixpkgs.nixlore.dev>
In-Reply-To: <165257.patch.62f673823937@nixpkgs.nixlore.dev>
References: <165257@nixpkgs.nixlore.dev> <165257.patch.62f673823937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165257#discussion_r832080206
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
> @@ -0,0 +1,87 @@
> [...]
> +    in
> +    {
> +      version = "5.17.0";
> +      suffix = "xanmod${release}";
> +      hash = "sha256-tVwc6vx3SAToasbCCz8IuESfHd3NvPM34FrzbBK7Sfc=";
> +    };
> +
> +  xanmodKernelsFor = { version, suffix, hash }: buildLinux (args // rec {

Tiny nit:

```suggestion
  xanmodKernelFor = { version, suffix, hash }: buildLinux (args // rec {
```
