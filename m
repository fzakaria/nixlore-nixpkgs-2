From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca
Date: Thu, 19 Nov 2020 15:44:22 +0000
Message-ID: <97225.rc526989459@nixpkgs.nixlore.dev>
In-Reply-To: <97225.patch.b9fc56839041@nixpkgs.nixlore.dev>
References: <97225@nixpkgs.nixlore.dev> <97225.patch.b9fc56839041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97225#discussion_r526989459
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,76 @@
> [...]
> +        type = lib.types.str;
> +        default = "";
> +        description =
> +          "Path to file containing password of your first provisioner.";
> +      };
> +      user = lib.mkOption {
> +        type = lib.types.str;
> +        default = "admin";

A nit, but I think we should stick to the official example as the default. https://smallstep.com/docs/step-ca/getting-started

```suggestion
        default = "you@smallstep.com";
```
