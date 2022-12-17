From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Sat, 17 Dec 2022 18:11:00 +0000
Message-ID: <205636.rc1051438200@nixpkgs.nixlore.dev>
In-Reply-To: <205636.rc1045327953@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.rc1045327953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1051438200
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

After searching for a while, I couldn't find documentation on communication between VMs and went for the simple option of forwarding port a port on the host to the guest after adding the `openFirewall` option. To use a client machine, I'd need a code snippet to show how that's done.
