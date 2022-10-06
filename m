From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: tailscale: option to disable path warning
Date: Thu, 06 Oct 2022 16:40:22 +0000
Message-ID: <194768.rc989269995@nixpkgs.nixlore.dev>
In-Reply-To: <194768.patch.00111980f1d9@nixpkgs.nixlore.dev>
References: <194768@nixpkgs.nixlore.dev> <194768.patch.00111980f1d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194768#discussion_r989269995
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -32,6 +33,12 @@ in {
>        description = lib.mdDoc "Username or user ID of the user allowed to to fetch Tailscale TLS certificates for the node.";
>      };
>  
> +    ignoreReversePathFilter = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = "Do not warn about strict reverse path filtering.";

```suggestion
      description = lib.mdDoc "Do not warn about strict reverse path filtering.";
```
