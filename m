From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy-sh: init module
Date: Thu, 01 Sep 2022 13:10:11 +0000
Message-ID: <189269.rc960635375@nixpkgs.nixlore.dev>
In-Reply-To: <189269.patch.bbf5ba11b488@nixpkgs.nixlore.dev>
References: <189269@nixpkgs.nixlore.dev> <189269.patch.bbf5ba11b488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189269#discussion_r960635375
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -0,0 +1,54 @@
> [...]
> +          type = types.str;
> +          default = "";
> +          description = "Public facing base URL of the service.";
> +          example = "https://ntfy.sh";
> +        };
> +      };
> +
> +      default = { };

Can the software run with no setting by default?
