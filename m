From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avalanchego: 1.10.5 -> 1.10.8
Date: Wed, 23 Aug 2023 03:17:27 +0000
Message-ID: <250766.rc1302428954@nixpkgs.nixlore.dev>
In-Reply-To: <250766.patch.c0091bd150c1@nixpkgs.nixlore.dev>
References: <250766@nixpkgs.nixlore.dev> <250766.patch.c0091bd150c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250766#discussion_r1302428954
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/avalanchego/default.nix b/pkgs/applications/networking/avalanchego/default.nix
> @@ -40,6 +40,6 @@ buildGoModule rec {
>      homepage = "https://github.com/ava-labs/avalanchego";
>      changelog = "https://github.com/ava-labs/avalanchego/releases/tag/v${version}";
>      license = licenses.bsd3;
> -    maintainers = with maintainers; [ urandom ];
> +    maintainers = with maintainers; [ urandom qjoly ];

This change is unrelated to the version bump, so you should split it into a separate commit.
