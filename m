From: "xlambein" <xlambein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Thu, 19 Jan 2023 18:15:23 +0000
Message-ID: <210666.rc1081648844@nixpkgs.nixlore.dev>
In-Reply-To: <210666.rc1081486268@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev> <210666.rc1081486268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#discussion_r1081648844
X-GitHub-Login: xlambein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
> @@ -0,0 +1,291 @@
> [...]
> +
> +      options.enabled = mkOption {
> +        default = false;
> +        type = bool;
> +        description = mdDoc ''
> +          Whether to execute this wake-up check.
> +        '';
> +      };

Yeah I didn't use `mkEnableOption` because this isn't really a "nixos-style" `enable` option, but if you think it's better to use it here that's fine for me
