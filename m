From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Mon, 25 Oct 2021 21:54:47 +0000
Message-ID: <142758.rc735995134@nixpkgs.nixlore.dev>
In-Reply-To: <142758.rc735175417@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.rc735175417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r735995134
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/heisenbridge.nix b/nixos/modules/services/misc/heisenbridge.nix
> @@ -0,0 +1,185 @@
> [...]
> +
> +        needBindingCap = mkOption {
> +            type = types.bool;
> +            description = "Whether the daemon needs to bind to ports below 1024 (e.g. for the ident service)";
> +            default = false;
> +        };
> +
> +        debug = mkOption {

from the looks of it you've already mapped all the useful ones except the two for the identity server. 👍 for adding those too, especially for the capability thing.
