From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.lenovo-legion: init at 2023-04-02-16-53-51
Date: Thu, 27 Apr 2023 14:57:38 +0000
Message-ID: <228506.rc1179293224@nixpkgs.nixlore.dev>
In-Reply-To: <228506.patch.77a95ebc947a@nixpkgs.nixlore.dev>
References: <228506@nixpkgs.nixlore.dev> <228506.patch.77a95ebc947a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228506#discussion_r1179293224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/default.nix b/pkgs/os-specific/linux/lenovo-legion/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mkdir -p $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/platform/x86
> +    install -p -D -m 444 *.ko $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/platform/x86
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A Linux kernel module for controlling fan and power in Lenovo Legion laptops";

```suggestion
    description = "Linux kernel module for controlling fan and power in Lenovo Legion laptops";
```
nit
