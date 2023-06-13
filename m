From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 06:57:11 +0000
Message-ID: <234615.rc1227619972@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1227400847@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1227400847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227619972
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,174 @@
> [...]
> +              };
> +            };
> +          })
> +        ]);
> +        description = lib.mdDoc "Attrset of dconf profiles.";
> +      };
> +
> +      defaultProfile = lib.mkOption {

This is taken from https://github.com/NixOS/nixpkgs/pull/189099. You are the expert. ;) I can add this as a document instead.
