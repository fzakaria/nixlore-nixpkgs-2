From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca
Date: Thu, 19 Nov 2020 15:33:44 +0000
Message-ID: <97225.rc526980918@nixpkgs.nixlore.dev>
In-Reply-To: <97225.patch.b9fc56839041@nixpkgs.nixlore.dev>
References: <97225@nixpkgs.nixlore.dev> <97225.patch.b9fc56839041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97225#discussion_r526980918
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,76 @@
> [...]
> +      };
> +      address = lib.mkOption {
> +        type = lib.types.str;
> +        default = "";
> +        description = "Address to listen at, defaults to all interfaces.";
> +      };
> +      port = lib.mkOption {
> +        type = lib.types.int;

`lib.types.port` is preferred for ports. https://nixos.org/manual/nixos/stable/index.html#sec-option-types-basic
