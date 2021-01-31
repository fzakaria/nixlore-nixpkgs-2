From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add virtualisation.msize option
Date: Sun, 31 Jan 2021 17:43:22 +0000
Message-ID: <111462.rc567459368@nixpkgs.nixlore.dev>
In-Reply-To: <111462.rc567441265@nixpkgs.nixlore.dev>
References: <111462@nixpkgs.nixlore.dev> <111462.rc567441265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111462#discussion_r567459368
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -275,6 +275,16 @@ in
> [...]
>  
> +    virtualisation.msize =
> +      mkOption {
> +        default = null;
> +        type = types.nullOr types.ints.unsigned;
> +        description =
> +          ''
> +            msize used for mounting 9p file systems, in bytes.

Is this better then?
