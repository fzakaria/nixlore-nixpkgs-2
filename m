From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Mon, 12 Dec 2022 00:33:07 +0000
Message-ID: <205636.rc1045326737@nixpkgs.nixlore.dev>
In-Reply-To: <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1045326737
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,189 @@
> [...]
> +
> +  # Todo: more expressive type?
> +  typeTriggerRule = types.attrs;
> +
> +in {
> +  options = {
> +    services.webhook = {
> +      enable = mkEnableOption (mdDoc "Webhook is server written in Go, that allows you to create HTTP endpoints (hooks), which execute configured commands for any person or service that knows the URL.");

Please add a link.
