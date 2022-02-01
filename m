From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Zammad
Date: Tue, 01 Feb 2022 20:22:17 +0000
Message-ID: <157693.rc796978264@nixpkgs.nixlore.dev>
In-Reply-To: <157693.patch.13e35662ccfc@nixpkgs.nixlore.dev>
References: <157693@nixpkgs.nixlore.dev> <157693.patch.13e35662ccfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157693#discussion_r796978264
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -0,0 +1,217 @@
> [...]
> +        type = lib.types.str;
> +        default = "127.0.0.1";
> +        example = "192.168.23.42";
> +        description = "Host address.";
> +      };
> +
> +      port = lib.mkOption {
> +        type = lib.types.int;

```suggestion
        type = lib.types.port;
```
(also for other port options)
