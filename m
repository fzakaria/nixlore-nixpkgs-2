From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Sun, 18 Dec 2022 12:55:53 +0000
Message-ID: <205636.rc1051595368@nixpkgs.nixlore.dev>
In-Reply-To: <205636.rc1051495084@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.rc1051495084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1051595368
X-GitHub-Login: ghost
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

This is valid CommonMark called a shortcut reference link

https://spec.commonmark.org/0.30/#shortcut-reference-link

I don't know how to test whether https://search.nixos.org/options supports it, but if it uses CommonMark, it should. Is there documentation for that?
