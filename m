From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Sun, 14 Aug 2022 15:38:41 +0000
Message-ID: <176025.rc945307642@nixpkgs.nixlore.dev>
In-Reply-To: <176025.patch.aa82e13c8f27@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev> <176025.patch.aa82e13c8f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025#discussion_r945307642
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
> @@ -0,0 +1,137 @@
> [...]
> +        Look <link xlink:href="https://github.com/tulir/mautrix-whatsapp/wiki/Bridge-setup">here</link> for documentation.
> +      '';
> +      default = {
> +        homeserver = {
> +          domain = config.services.matrix-synapse.settings.server_name;
> +        };
> +        appservice = rec {
> +          address = http://localhost:29318;

```suggestion
          address = "http://localhost:29318";
```
I'm pretty sure URLs should be quoted now.
