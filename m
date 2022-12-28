From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Wed, 28 Dec 2022 11:10:28 +0000
Message-ID: <205636.rc1058269012@nixpkgs.nixlore.dev>
In-Reply-To: <205636.rc1057894327@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.rc1057894327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1058269012
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,163 @@
> [...]
> +        default = "hooks";
> +        example = "protocol://yourserver:port/PREFIX/:hook-id";
> +        description = mdDoc ''
> +          The URL path prefix to use for served hooks.
> +        '';
> +      };
> +      hooks = mkOption {
> +        type = types.str;

Oh, then it seems like we can start with reverting that commit and adding a `freeformType` as suggested.

> To be honest though, I'm kind of mentally done with this PR

That's fine, I can take over. Thanks for the work done!
