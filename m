From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/installer: add kexec-boot
Date: Thu, 09 Jun 2022 11:00:35 +0000
Message-ID: <161253.rc893364886@nixpkgs.nixlore.dev>
In-Reply-To: <161253.rc811306610@nixpkgs.nixlore.dev>
References: <161253@nixpkgs.nixlore.dev> <161253.rc811306610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161253#discussion_r893364886
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/kexec/kexec-boot.nix b/nixos/modules/installer/kexec/kexec-boot.nix
> @@ -0,0 +1,50 @@
> [...]
> +{ pkgs
> +, modulesPath
> +, config
> +, ...
> +}:
> +{
> +  imports = [
> +    (modulesPath + "/installer/netboot/netboot-minimal.nix")

Unresolved for visibility. This is discussion is still relevant.
