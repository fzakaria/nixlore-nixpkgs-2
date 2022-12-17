From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Sat, 17 Dec 2022 23:04:36 +0000
Message-ID: <205636.rc1051495084@nixpkgs.nixlore.dev>
In-Reply-To: <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1051495084
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,221 @@
> [...]
> +  # We might merge with "or" (perhaps?), but until then, allow only a single definition.
> +  typeTriggerRule = types.uniq types.attrs;
> +
> +in {
> +  options = {
> +    services.webhook = {
> +      enable = mkEnableOption (mdDoc ''
> +        [Webhook] is server written in Go, that allows you to create HTTP endpoints (hooks),

Are you certain this is valid Markdown? I never knew about this syntax for links.
