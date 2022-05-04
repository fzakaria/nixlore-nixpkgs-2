From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: add bcachefs tests
Date: Wed, 04 May 2022 12:32:50 +0000
Message-ID: <156071.rc864774976@nixpkgs.nixlore.dev>
In-Reply-To: <156071.patch.39b9cf311be0@nixpkgs.nixlore.dev>
References: <156071@nixpkgs.nixlore.dev> <156071.patch.39b9cf311be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156071#discussion_r864774976
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -688,6 +688,79 @@ in {
> [...]
> +        "mkfs.ext3 -L boot /dev/vda1",
> +        "mkdir -p /mnt/boot",
> +        "mount /dev/vda1 /mnt/boot",
> +      )
> +    '';
> +  };
> +
> +#  bcachefsEncrypted = makeInstallerTest "bcachefs-encrypted" {

there should be a comment explaining why its commented
