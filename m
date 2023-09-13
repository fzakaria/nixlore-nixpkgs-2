From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbeans: 18 -> 19
Date: Wed, 13 Sep 2023 06:00:15 +0000
Message-ID: <254152.rc1324008665@nixpkgs.nixlore.dev>
In-Reply-To: <254152.patch.759ee3cebb12@nixpkgs.nixlore.dev>
References: <254152@nixpkgs.nixlore.dev> <254152.patch.759ee3cebb12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254152#discussion_r1324008665
X-GitHub-Login: natsukium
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

Would you please add yourself to the maintainers in another commit?
