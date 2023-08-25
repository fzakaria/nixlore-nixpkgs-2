From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unpackerr: init
Date: Fri, 25 Aug 2023 08:36:14 +0000
Message-ID: <241605.rc1305368842@nixpkgs.nixlore.dev>
In-Reply-To: <241605.patch.554459899542@nixpkgs.nixlore.dev>
References: <241605@nixpkgs.nixlore.dev> <241605.patch.554459899542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241605#discussion_r1305368842
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -0,0 +1,66 @@
> [...]
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.unpackerr = {
> +      description = "Unpackerr";

Can you use a more descriptive string? 
For example something from `unpackerr.meta.description` ?
