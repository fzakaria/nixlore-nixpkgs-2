From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mautrix-whatsapp: various fixes
Date: Mon, 04 Sep 2023 13:24:42 +0000
Message-ID: <253196.rc1314946390@nixpkgs.nixlore.dev>
In-Reply-To: <253196.rc1314928745@nixpkgs.nixlore.dev>
References: <253196@nixpkgs.nixlore.dev> <253196.rc1314928745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253196#discussion_r1314946390
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
> @@ -11,53 +11,47 @@
> [...]
> -            {
> -              type = "file";
> -              format = "json";
> -            }
> -          ];
> -        };
> -      };
> +      default = defaultConfig;

Ah, yes, but this way you can see the defaults from the option documentation.
