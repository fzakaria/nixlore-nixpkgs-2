From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Sun, 24 Oct 2021 21:55:20 +0000
Message-ID: <142758.rc735175787@nixpkgs.nixlore.dev>
In-Reply-To: <142758.patch.4d69ad4b1f41@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.patch.4d69ad4b1f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r735175787
X-GitHub-Login: pennae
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

this name is a little unclear. maybe `allowPrivilegedBind`?
