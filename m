From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Tue, 26 Jan 2021 14:30:34 +0000
Message-ID: <110822.rc564553659@nixpkgs.nixlore.dev>
In-Reply-To: <110822.patch.ddd8849c8273@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.patch.ddd8849c8273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r564553659
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,113 @@
> [...]
> +        default = "localhost";
> +        description = "Hostname/FQDN of your CA.";
> +      };
> +      address = lib.mkOption {
> +        type = lib.types.str;
> +        default = "127.0.0.1";
> +        example = "0.0.0.0";
> +        description = ''Address to listen at, defaults to all interfaces.'';

This description diverges from the actual configuration.

```suggestion
        description = ''The address the CA will listen at.'';
```
