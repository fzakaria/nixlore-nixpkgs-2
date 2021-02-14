From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualization/amazon-init: enable option
Date: Sun, 14 Feb 2021 05:46:32 +0000
Message-ID: <112332.rc575757681@nixpkgs.nixlore.dev>
In-Reply-To: <112332.patch.a6766bee7bee@nixpkgs.nixlore.dev>
References: <112332@nixpkgs.nixlore.dev> <112332.patch.a6766bee7bee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112332#discussion_r575757681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
> @@ -41,20 +45,45 @@ let
> [...]
> +      description = ''
> +        Enable or disable the amazon-init service.
> +      '';
> +    };
> +
> +    script = mkOption {
> +      default = script;
> +      type = types.str;

I am really unsure about this type. Is it lines that get executed or a file? Maybe adding an example would be helpful, too.
