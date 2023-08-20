From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Netbox added keycloakClientSecret Option
Date: Sun, 20 Aug 2023 15:12:52 +0000
Message-ID: <250225.rc1299393548@nixpkgs.nixlore.dev>
In-Reply-To: <250225.patch.f50e8029cbaf@nixpkgs.nixlore.dev>
References: <250225@nixpkgs.nixlore.dev> <250225.patch.f50e8029cbaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250225#discussion_r1299393548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -171,6 +172,14 @@ in {
> [...]
>        '';
>      };
> +    keycloakClientSecret = mkOption
> +      {
> +        type = types.path;
> +        default = "";
> +        description = lib.mdDoc ''
> +          File where the secret for the keycloak client secret is located.

```suggestion
          File that contains the keycloak client secret.
```
