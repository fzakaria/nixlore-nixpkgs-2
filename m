From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.image: init
Date: Thu, 02 Dec 2021 23:00:53 +0000
Message-ID: <148186.rc761529695@nixpkgs.nixlore.dev>
In-Reply-To: <148186.patch.a5f07c52e301@nixpkgs.nixlore.dev>
References: <148186@nixpkgs.nixlore.dev> <148186.patch.a5f07c52e301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148186#discussion_r761529695
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/make-image.nix b/nixos/modules/virtualisation/make-image.nix
> @@ -0,0 +1,81 @@
> [...]
> +      };
> +      partitionTableType = mkOption {
> +        type = types.enum [ "legacy" "efi" "legacy+gpt" "hybrid" "none" ];
> +        default = "legacy";
> +        example = "efi";
> +        description = ''
> +          Type of partition table to use for the image, available options are <literal>legacy</literal>, <literal>efi</literal>, <literal>legacy+gpt</literal>, <literal>hybrid</literal> or <literal>none</literal>. For additional information about each option: <link>https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/make-disk-image.nix#L32</link>.
> +        '';

Missing `}`
