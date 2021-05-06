From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: fix escaping, types, allow multiple listeners
Date: Thu, 06 May 2021 08:10:28 +0000
Message-ID: <121888.rc627179352@nixpkgs.nixlore.dev>
In-Reply-To: <121888.patch.729ec9f72e74@nixpkgs.nixlore.dev>
References: <121888@nixpkgs.nixlore.dev> <121888.patch.729ec9f72e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121888#discussion_r627179352
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
> @@ -35,6 +35,29 @@ let
> [...]
> +          Address to listen on.
> +        '';
> +      };
> +
> +      port = mkOption {
> +        default = port;
> +        example = port;
> +        type = types.int;

```suggestion
        type = types.port;
```
?
