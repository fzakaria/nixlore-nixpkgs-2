From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Mon, 12 Dec 2022 00:42:17 +0000
Message-ID: <205636.rc1045328477@nixpkgs.nixlore.dev>
In-Reply-To: <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1045328477
X-GitHub-Login: roberth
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

Copy paste error?

Is it about https://github.com/adnanh/webhook/blob/master/docs/Hook-Rules.md ?
