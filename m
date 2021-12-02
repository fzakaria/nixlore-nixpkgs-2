From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.image: init
Date: Thu, 02 Dec 2021 18:58:11 +0000
Message-ID: <148186.rc761382780@nixpkgs.nixlore.dev>
In-Reply-To: <148186.rc761345531@nixpkgs.nixlore.dev>
References: <148186@nixpkgs.nixlore.dev> <148186.rc761345531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148186#discussion_r761382780
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qcow.nix b/nixos/modules/virtualisation/qcow.nix
> @@ -0,0 +1,66 @@
> [...]
> +        example = 8192;
> +        description = ''
> +          The base size of the QCOW2 image in MiB.
> +        '';
> +      };
> +      additionalImageSpace = mkOption {
> +        type = types.int;
> +        default = 0;

I would say 512, since its the default from make-disk-image. and would be weird to have a new default in a new layer
