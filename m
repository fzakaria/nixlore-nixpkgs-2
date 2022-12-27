From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Tue, 27 Dec 2022 16:19:31 +0000
Message-ID: <205636.rc1057770375@nixpkgs.nixlore.dev>
In-Reply-To: <205636.rc1052257235@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.rc1052257235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1057770375
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,160 @@
> [...]
> +  options = {
> +    services.webhook = {
> +      enable = mkEnableOption (mdDoc ''
> +        [Webhook] is a server written in Go that allows you to create HTTP endpoints (hooks),
> +        which execute configured commands for any person or service that knows the URL.
> +
> +        [Webhook]: https://github.com/adnanh/webhook
> +      '');

I'll adapt the text to fix the `Whether to enable` prefix.
