From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.directBoot`
Date: Thu, 25 May 2023 20:41:52 +0000
Message-ID: <234034.rc1205985167@nixpkgs.nixlore.dev>
In-Reply-To: <234034.patch.610f60231fde@nixpkgs.nixlore.dev>
References: <234034@nixpkgs.nixlore.dev> <234034.patch.610f60231fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234034#discussion_r1205985167
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -742,6 +743,39 @@ in
> [...]
> +            if you want to test netboot, you might be interested into disabling this.
> +
> +            This is enabled by default if you don't enable bootloaders.
> +            Read more about this feature: <https://qemu-project.gitlab.io/qemu/system/linuxboot.html>.
> +          '';
> +      };
> +      initrd =
> +        mkOption {

It's confusing that this is indented differently to the other option.  Either style is fine, but let's be consistent!
