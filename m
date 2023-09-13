From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbeans: 18 -> 19
Date: Wed, 13 Sep 2023 06:03:24 +0000
Message-ID: <254152.rc1324010728@nixpkgs.nixlore.dev>
In-Reply-To: <254152.rc1324008665@nixpkgs.nixlore.dev>
References: <254152@nixpkgs.nixlore.dev> <254152.rc1324008665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254152#discussion_r1324010728
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/netbeans/default.nix b/pkgs/applications/editors/netbeans/default.nix
> @@ -68,7 +68,7 @@ stdenv.mkDerivation {
>        binaryBytecode
>        binaryNativeCode
>      ];
> -    maintainers = with lib.maintainers; [ sander rszibele ];
> +    maintainers = with lib.maintainers; [ sander rszibele kashw2 ];

fixed in https://github.com/NixOS/nixpkgs/pull/254152/commits/759ee3cebb1221649e69d2859aeb4cbcecdd5d84
