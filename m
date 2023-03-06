From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 06 Mar 2023 18:49:53 +0000
Message-ID: <193679.rc1126884819@nixpkgs.nixlore.dev>
In-Reply-To: <193679.patch.b59ce883fae0@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.patch.b59ce883fae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1126884819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/nwaku.nix b/nixos/modules/services/security/nwaku.nix
> @@ -0,0 +1,318 @@
> [...]
> +        };
> +
> +        nodekey = mkOption {
> +          type = types.nullOr types.str;
> +          default = null;
> +          example = "abcd1234abcd1234abcd1234abcd1234abcd1234abcd1234abcd1234abcd1234";
> +          description = mdDoc "P2P node private key as 64 char hex string.";
> +        };

This should be a file type because otherwise it is publicaly readable by everyone on the system.
