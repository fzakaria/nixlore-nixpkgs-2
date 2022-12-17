From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Sat, 17 Dec 2022 22:54:31 +0000
Message-ID: <205636.rc1051494181@nixpkgs.nixlore.dev>
In-Reply-To: <205636.rc1045327171@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.rc1045327171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1051494181
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,189 @@
> [...]
> +          group = cfg.group;
> +          description = "Webhook daemon user";
> +        };
> +    };
> +
> +    users.groups = mkIf (cfg.group == defaultUser) {
> +      ${defaultUser} = {};
> +    };

OK, changes are in https://github.com/NixOS/nixpkgs/pull/205636/commits/9b34c109c687d27efac10ac7fe75549d4c7eafa1
