From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.image: init
Date: Thu, 02 Dec 2021 11:09:48 +0000
Message-ID: <148186.rc760989990@nixpkgs.nixlore.dev>
In-Reply-To: <148186.rc760936957@nixpkgs.nixlore.dev>
References: <148186@nixpkgs.nixlore.dev> <148186.rc760936957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148186#discussion_r760989990
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qcow.nix b/nixos/modules/virtualisation/qcow.nix
> @@ -0,0 +1,66 @@
> [...]
> +        default = 256;
> +        example = 512;
> +        description = ''
> +          The size of the boot partition, only takes effect if <literal>virtualisation.qcow.partitionTableType</literal> is set to <literal>efi</literal> or <literalhybrid</literal>.
> +        '';
> +      };
> +      imagePartitionTableType = mkOption {
> +        type = types.str;

done.
