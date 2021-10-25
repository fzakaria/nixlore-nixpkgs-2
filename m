From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Mon, 25 Oct 2021 08:48:06 +0000
Message-ID: <142758.rc735386619@nixpkgs.nixlore.dev>
In-Reply-To: <142758.rc735175787@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.rc735175787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r735386619
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/heisenbridge.nix b/nixos/modules/services/misc/heisenbridge.nix
> @@ -0,0 +1,185 @@
> [...]
> +
> +        port = mkOption {
> +            type = types.port;
> +            description = "The port to listen on";
> +            default = 9898;
> +        };
> +
> +        needBindingCap = mkOption {

I took the module for the matrix-appservice-irc as a base, which uses that name too. But a quick search option shows that it is the only one. Do have some other modules that have a similar option as reference?
