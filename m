From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.image: init
Date: Thu, 02 Dec 2021 18:00:55 +0000
Message-ID: <148186.rc761342392@nixpkgs.nixlore.dev>
In-Reply-To: <148186.rc760937567@nixpkgs.nixlore.dev>
References: <148186@nixpkgs.nixlore.dev> <148186.rc760937567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148186#discussion_r761342392
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qcow.nix b/nixos/modules/virtualisation/qcow.nix
> @@ -0,0 +1,66 @@
> [...]
> +        default = "legacy";
> +        example = "efi";
> +        description = ''
> +          Type of partition table to use for the image, available options are <literal>legacy</literal>, <literal>efi</literal>, <literal>legacy+gpt</literal>, <literal>hybrid</literal> or <literal>none</literal>. For additional information about eacch option: <link>https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/make-disk-image.nix#L32</link>.
> +        '';
> +      };
> +      filesystemType = mkOption {
> +        type = types.str;

Well, what if we make it possible to modify the filesystem too in nixos-generators?
