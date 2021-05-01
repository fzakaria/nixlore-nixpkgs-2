From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various systemd fixes and cleanups
Date: Sat, 01 May 2021 08:46:41 +0000
Message-ID: <121371.rc624452349@nixpkgs.nixlore.dev>
In-Reply-To: <121371.patch.5d251dcdbf41@nixpkgs.nixlore.dev>
References: <121371@nixpkgs.nixlore.dev> <121371.patch.5d251dcdbf41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121371#discussion_r624452349
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0016-kmod-static-nodes.service-Update-ConditionFileNotEmp.patch b/pkgs/os-specific/linux/systemd/0016-kmod-static-nodes.service-Update-ConditionFileNotEmp.patch
> @@ -1,27 +1,32 @@
> [...]
>  +++ b/units/kmod-static-nodes.service.in
> -@@ -12,7 +12,7 @@ Description=Create list of static device nodes for the current kernel
> +@@ -12,7 +12,9 @@ Description=Create list of static device nodes for the current kernel
>   DefaultDependencies=no
>   Before=sysinit.target systemd-tmpfiles-setup-dev.service
>   ConditionCapability=CAP_SYS_MODULE
>  -ConditionFileNotEmpty=/lib/modules/%v/modules.devname
> -+ConditionFileNotEmpty=/run/booted-system/kernel-modules/lib/modules/%v/modules.devname

Jeesh gihub is bad at visualizing patches of patches :)
