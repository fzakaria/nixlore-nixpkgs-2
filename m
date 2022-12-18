From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Sun, 18 Dec 2022 19:41:31 +0000
Message-ID: <205636.rc1051654843@nixpkgs.nixlore.dev>
In-Reply-To: <205636.rc1051619834@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.rc1051619834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1051654843
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,159 @@
> [...]
> +        [Webhook]: https://github.com/adnanh/webhook
> +      '');
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.webhook;
> +        defaultText = "pkgs.webhook";
> +        example = literalExample "pkgs.webhook";

```
trace: warning: literalExample is deprecated, use literalExpression instead, or use literalDocBook for a non-Nix description.
```
