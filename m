From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keter: 2.0 -> 2.1
Date: Wed, 21 Jun 2023 16:23:04 +0000
Message-ID: <225877.rc1237274736@nixpkgs.nixlore.dev>
In-Reply-To: <225877.patch.45539f85522d@nixpkgs.nixlore.dev>
References: <225877@nixpkgs.nixlore.dev> <225877.patch.45539f85522d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225877#discussion_r1237274736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -1,53 +1,82 @@
> [...]
> +            type = lib.types.listOf (lib.types.submodule {
> +              options = {
> +                host = lib.mkOption {
> +                  type = lib.types.str;
> +                  description = lib.mdDoc "host";
> +                };
> +                port = lib.mkOption {
> +                  type = lib.types.int;

```suggestion
                  type = lib.types.port;
```
