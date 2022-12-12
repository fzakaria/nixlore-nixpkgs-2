From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Mon, 12 Dec 2022 00:39:47 +0000
Message-ID: <205636.rc1045327953@nixpkgs.nixlore.dev>
In-Reply-To: <205636.r1212786507@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.r1212786507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1045327953
X-GitHub-Login: roberth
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

Maybe add a client node to test the `openFirewall` option?
