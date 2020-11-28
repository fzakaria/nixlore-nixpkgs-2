From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: init 0.96.0
Date: Sat, 28 Nov 2020 17:32:07 +0000
Message-ID: <98234.rc532083337@nixpkgs.nixlore.dev>
In-Reply-To: <98234.patch.903b2aa9a628@nixpkgs.nixlore.dev>
References: <98234@nixpkgs.nixlore.dev> <98234.patch.903b2aa9a628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98234#discussion_r532083337
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -0,0 +1,433 @@
> [...]
> +      description = "Open ports in the firewall for the n8n web interface.";
> +    };
> +
> +    package = mkOption {
> +      type = types.path;
> +      default = pkgs.n8n;
> +      defaultText = "pkgs.n8n";
> +      description = "Package containing the n8n program";

Please review all your `description`s provided for each option and be sure to consistently include a period at the end.
