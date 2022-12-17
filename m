From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Sat, 17 Dec 2022 22:55:03 +0000
Message-ID: <205636.rc1051494241@nixpkgs.nixlore.dev>
In-Reply-To: <205636.rc1045328477@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.rc1045328477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1051494241
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,189 @@
> [...]
> +        description = mdDoc "specifies the HTTP status code to be returned upon success";
> +      };
> +
> +
> +      triggerRule = mkOption {
> +        type = types.nullOr typeTriggerRule;
> +        default = null;
> +        description = mdDoc "specifies the list of headers that will be returned in HTTP response for the hook";

I removed it for now as it's not used anywhere atm. It could be introduced in another PR
