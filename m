From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 14 Feb 2022 21:48:13 +0000
Message-ID: <158605.rc806266040@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc806133477@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc806133477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r806266040
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -176,548 +169,497 @@ in {
> [...]
> -        type = types.lines;
> -        default = "";
> -        description = ''
> -          Extra config options for matrix-synapse.
> -        '';
>        };
> +
>        extraConfigFiles = mkOption {

It's not a regression no, not much we can do about it other than do "proper" secrets handling later
