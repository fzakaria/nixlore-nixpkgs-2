From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kavita: init
Date: Mon, 01 May 2023 21:40:06 +0000
Message-ID: <228002.rc1181914156@nixpkgs.nixlore.dev>
In-Reply-To: <228002.patch.71eb54d28659@nixpkgs.nixlore.dev>
References: <228002@nixpkgs.nixlore.dev> <228002.patch.71eb54d28659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228002#discussion_r1181914156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
> @@ -0,0 +1,85 @@
> [...]
> +      type = lib.types.port;
> +      description = lib.mdDoc "Port to bind to.";
> +    };
> +    ipAdresses = lib.mkOption {
> +      default = ["0.0.0.0" "::"];
> +      type = lib.types.listOf lib.types.str;
> +      description = lib.mdDoc "IP Adresses to bind to. The default is to bind to all IPv4
> +      and IPv6 addresses.";

```suggestion
      description = lib.mdDoc "IP Adresses to bind to. The default is to bind to all IPv4 and IPv6 addresses.";
```
