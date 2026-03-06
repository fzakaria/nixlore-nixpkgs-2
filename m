From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lavalink: refactor
Date: Fri, 06 Mar 2026 01:35:02 +0000
Message-ID: <483466.rc2893282523@nixpkgs.nixlore.dev>
In-Reply-To: <483466.patch.21fb6c4fdabf@nixpkgs.nixlore.dev>
References: <483466@nixpkgs.nixlore.dev> <483466.patch.21fb6c4fdabf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483466#discussion_r2893282523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260306013502.v1j1aN-Oe9rp2Q-LkKhz6JHC3qYKKFul03Y_ry-3Uyo@z>

> diff --git a/nixos/modules/services/audio/lavalink.nix b/nixos/modules/services/audio/lavalink.nix
> @@ -211,125 +362,153 @@ in
> [...]
> +                  "configName"
> +                  "extraConfig"
> +                  "settings"
> +                  "hash"
> +                ]
> +              ))
> +            ];
> +          };

This would be way more readable, if it would be in the first let in at the top
