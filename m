From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Thu, 16 Feb 2023 21:09:27 +0000
Message-ID: <140669.rc1109025527@nixpkgs.nixlore.dev>
In-Reply-To: <140669.rc777231371@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.rc777231371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r1109025527
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -662,6 +665,15 @@ in
>            '';
>        };
>  
> +    virtualisation.persistentBootDisk =
> +      mkOption {
> +        default = false;

When this is false, the code above is not touched, so this is actually the original behavior, correct?
