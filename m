From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit (Part 1)
Date: Sat, 20 Nov 2021 21:41:17 +0000
Message-ID: <144553.rc753717576@nixpkgs.nixlore.dev>
In-Reply-To: <144553.patch.3d47865f7fe8@nixpkgs.nixlore.dev>
References: <144553@nixpkgs.nixlore.dev> <144553.patch.3d47865f7fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144553#discussion_r753717576
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,142 @@
> [...]
> +              '';
> +            };
> +            global.trusted_servers = mkOption {
> +              type = types.listOf types.str;
> +              default = [ "matrix.org" ];
> +              description = "Servers trusted with signing server keys.";
> +            };
> +

nit: empty line (inconsistent with the formatting of the other options)
