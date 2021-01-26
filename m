From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Tue, 26 Jan 2021 23:24:02 +0000
Message-ID: <110822.rc564906970@nixpkgs.nixlore.dev>
In-Reply-To: <110822.rc564563715@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.rc564563715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r564906970
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,113 @@
> [...]
> +      port = lib.mkOption {
> +        type = lib.types.port;
> +        default = 8443;
> +        description = "Port to listen on.";
> +      };
> +      passwordFile = lib.mkOption {
> +        type = lib.types.path;
> +        default = null; # TODO test this

I think you mean the `example` should be set to that value, not the `default`. The `default` should definitely remain `null`.
