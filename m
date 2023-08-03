From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nvidia: clean up and add dynamic boost
Date: Thu, 03 Aug 2023 13:12:29 +0000
Message-ID: <244060.rc1283185086@nixpkgs.nixlore.dev>
In-Reply-To: <244060.rc1283152934@nixpkgs.nixlore.dev>
References: <244060@nixpkgs.nixlore.dev> <244060.rc1283152934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244060#discussion_r1283185086
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -238,6 +244,11 @@ in {
>            assertion = cfg.open -> (cfg.package ? open && cfg.package ? firmware);
>            message = "This version of NVIDIA driver does not provide a corresponding opensource kernel driver";
>          }
> +
> +        {

If it is, it's not documented
[510.39.01](https://download.nvidia.com/XFree86/Linux-x86_64/510.39.01/README/dynamicboost.html)
[510.47.03](https://download.nvidia.com/XFree86/Linux-x86_64/510.47.03/README/dynamicboost.html)
