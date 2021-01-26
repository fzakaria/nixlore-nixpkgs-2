From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Tue, 26 Jan 2021 23:26:54 +0000
Message-ID: <110822.rc564908135@nixpkgs.nixlore.dev>
In-Reply-To: <110822.rc564573654@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.rc564573654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r564908135
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,113 @@
> [...]
> +  options = {
> +    services.step-ca = {
> +      enable = lib.mkEnableOption "Step CA PKI Server.";
> +      stateDir = lib.mkOption {
> +        type = lib.types.str;
> +        default = "step-ca";
> +        description = "Directory name in /var/lib/ to store Step CA Service data";
> +      };

I agree. If this option is needed please allow an absolute path.
