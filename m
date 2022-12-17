From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Sat, 17 Dec 2022 15:51:28 +0000
Message-ID: <205636.rc1051421784@nixpkgs.nixlore.dev>
In-Reply-To: <205636.rc1045327953@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.rc1045327953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1051421784
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/services/webhook.nix b/nixos/tests/services/webhook.nix
> @@ -0,0 +1,28 @@
> [...]
> +  name = "webhook";
> +
> +  nodes = {
> +    webhookMachine = { pkgs, ... }: {
> +      services.webhook = {
> +        enable = true;
> +      };
> +    };

I was wondering why forwarding the port wasn't working... the manual doesn't mention how to communicate between nodes or if they're in the same network. I'll try and figure that out, but if it's not straight forward, a port-forward it'll be!
