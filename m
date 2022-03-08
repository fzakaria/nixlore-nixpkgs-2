From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `linux_zen` & `linux_lqx`: unify, add `updateScript` & `linux_lqx` -> 5.18.7
Date: Tue, 08 Mar 2022 13:30:37 +0000
Message-ID: <161773.rc821662502@nixpkgs.nixlore.dev>
In-Reply-To: <161773.patch.9da7308bb7e2@nixpkgs.nixlore.dev>
References: <161773@nixpkgs.nixlore.dev> <161773.patch.9da7308bb7e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161773#discussion_r821662502
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +  lqxVariant = {
> +    version = "5.16.12";
> +    suffix = "lqx2";
> +    sha256 = "YLc05sQ0LFoKDCzxMxZo7uD3H0uNIIo0cBNHT3CXVZo=";
> +    isLqx = true;
> +  };
> +  zenKernelsFor = {version, suffix, sha256, isLqx}: buildLinux (args // {

```suggestion
  zenKernelsFor = { version, suffix, sha256, isLqx }: buildLinux (args // {
```
