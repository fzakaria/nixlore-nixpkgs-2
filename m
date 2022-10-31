From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: replace boot.isContainer with boot.kernel.enable
Date: Mon, 31 Oct 2022 11:12:04 +0000
Message-ID: <197917.rc1009295971@nixpkgs.nixlore.dev>
In-Reply-To: <197917.patch.182575a60d7e@nixpkgs.nixlore.dev>
References: <197917@nixpkgs.nixlore.dev> <197917.patch.182575a60d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197917#discussion_r1009295971
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -20,6 +20,9 @@ in
>    ###### interface
>  
>    options = {
> +    boot.kernel.enable = mkEnableOption (lib.mdDoc "the linux kernel. This is useful for systemds like containers which do not require a kernel.") // {

```suggestion
    boot.kernel.enable = mkEnableOption (lib.mdDoc "the Linux kernel. This is useful for systemd-like containers which do not require a kernel.") // {
```
