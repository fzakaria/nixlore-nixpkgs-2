From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: add nbd service and test
Date: Wed, 09 Mar 2022 12:01:29 +0000
Message-ID: <163009.rc822576493@nixpkgs.nixlore.dev>
In-Reply-To: <163009.rc822039813@nixpkgs.nixlore.dev>
References: <163009@nixpkgs.nixlore.dev> <163009.rc822039813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163009#discussion_r822576493
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nbd.nix b/nixos/modules/services/networking/nbd.nix
> @@ -0,0 +1,152 @@
> [...]
> +            <manvolnum>5</manvolnum></citerefentry>.
> +          '';
> +        };
> +
> +        exports = mkOption {
> +          description = "Files or block devices to make available over the network.";
> +          default = { };
> +          type = with types; attrsOf

Done.
