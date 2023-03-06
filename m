From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 06 Mar 2023 21:36:00 +0000
Message-ID: <193679.rc1127058325@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1126883967@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1126883967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1127058325
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/nwaku.nix b/nixos/modules/services/security/nwaku.nix
> @@ -0,0 +1,318 @@
> [...]
> +              default = true;
> +              description = mdDoc "Enable database migration at start.";
> +            };
> +          };
> +
> +          retentionPolicy = mkOption {
> +            type = types.str;
> +            default = "time:172800"; # 2 days

Do you need to assume?
https://github.com/NixOS/nixpkgs/blob/7dd2d027b4cadf8c829b446c76171c64c4e8b4a1/nixos/modules/services/security/nwaku.nix#L60-L64
