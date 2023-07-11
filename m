From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Tue, 11 Jul 2023 21:04:21 +0000
Message-ID: <241973.rc1260281023@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1259466676@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1259466676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1260281023
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -666,13 +680,119 @@ in {
> [...]
> +                    ];
> +                    description = "Type of this worker";
> +                    default = "synapse.app.generic_worker";
> +                  };
> +                  worker_name = lib.mkOption {
> +                    type = types.str;
> +                    description = "Unique name for this worker";
> +                  };

Done
