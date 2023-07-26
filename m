From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OrangePi r1 plus lts
Date: Wed, 26 Jul 2023 22:11:24 +0000
Message-ID: <230452.rc1275529614@nixpkgs.nixlore.dev>
In-Reply-To: <230452.patch.9a1ae69bd30f@nixpkgs.nixlore.dev>
References: <230452@nixpkgs.nixlore.dev> <230452.patch.9a1ae69bd30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230452#discussion_r1275529614
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -145,6 +146,30 @@ in {
>      ];
>    };
>  
> +  ubootRockchipTools = stdenv.mkDerivation ({

This is likely not necessary. See follow-up comment later down.
