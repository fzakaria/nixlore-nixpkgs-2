From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invoiceplane: Mark as broken, missing php 8 support
Date: Mon, 25 Jul 2022 13:39:21 +0000
Message-ID: <182557.rc928896660@nixpkgs.nixlore.dev>
In-Reply-To: <182557.patch.0434c8fbaa14@nixpkgs.nixlore.dev>
References: <182557@nixpkgs.nixlore.dev> <182557.patch.0434c8fbaa14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182557#discussion_r928896660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/invoiceplane/default.nix b/pkgs/servers/web-apps/invoiceplane/default.nix
> @@ -54,10 +57,16 @@ stdenv.mkDerivation rec {
>    };
>  
>    meta = with lib; {
> -    description = "Self-hosted open source application for managing your invoices, clients and payments";
> +    description = ''
> +      Self-hosted open source application for managing your invoices, clients
> +      and payments
> +    '';

```suggestion
    description = "Self-hosted open source application for managing your invoices, clients and payments";
```
