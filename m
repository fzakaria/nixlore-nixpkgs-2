From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Tue, 09 Aug 2022 23:09:24 +0000
Message-ID: <176025.rc941874641@nixpkgs.nixlore.dev>
In-Reply-To: <176025.patch.aa82e13c8f27@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev> <176025.patch.aa82e13c8f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025#discussion_r941874641
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
> @@ -0,0 +1,137 @@
> [...]
> +    };
> +
> +
> +    users.groups.mautrix-whatsapp = { };
> +    users.users.mautrix-whatsapp = {
> +      isSystemUser = true;
> +      group = "mautrix-whatsapp";
> +      home = ${dataDir};

```suggestion
      home = dataDir;
```
