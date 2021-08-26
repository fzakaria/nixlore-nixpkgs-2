From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing: 5.13-rc6 -> 5.14-rc1
Date: Thu, 26 Aug 2021 07:16:24 +0000
Message-ID: <130572.rc696356553@nixpkgs.nixlore.dev>
In-Reply-To: <130572.patch.8a64963e5ce1@nixpkgs.nixlore.dev>
References: <130572@nixpkgs.nixlore.dev> <130572.patch.8a64963e5ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130572#discussion_r696356553
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing.nix b/pkgs/os-specific/linux/kernel/linux-testing.nix
> @@ -3,15 +3,15 @@
>  with lib;
>  
>  buildLinux (args // rec {
> -  version = "5.13-rc6";
> -  extraMeta.branch = "5.12";
> +  version = "5.14-rc6";
> +  extraMeta.branch = "5.14";

```suggestion
  extraMeta.branch = lib.versions.majorMinor version;
```
