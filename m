From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/virtualisation/linode-image: init
Date: Thu, 18 Aug 2022 19:55:35 +0000
Message-ID: <155426.rc949540323@nixpkgs.nixlore.dev>
In-Reply-To: <155426.patch.7255cc30da0a@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev> <155426.patch.7255cc30da0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426#discussion_r949540323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/linode-config.nix b/nixos/modules/virtualisation/linode-config.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  ### Enable LISH and Linode Booting w/ GRUB
> +  #
> +  boot = {
> +    ### Add Required Kernel Modules
> +    # NOTE: These are not documented in the install guide
> +    #
> +    initrd.availableKernelModules = [

```suggestion
    # Add Required Kernel Modules
    # NOTE: These are not documented in the install guide
    initrd.availableKernelModules = [
```
