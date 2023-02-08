From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teos: 0.1.2 -> 0.2.0
Date: Wed, 08 Feb 2023 20:26:43 +0000
Message-ID: <215182.rc1100646334@nixpkgs.nixlore.dev>
In-Reply-To: <215182.patch.d034a585cbd0@nixpkgs.nixlore.dev>
References: <215182@nixpkgs.nixlore.dev> <215182.patch.d034a585cbd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215182#discussion_r1100646334
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/teos/default.nix b/pkgs/applications/blockchains/teos/default.nix
> @@ -28,7 +29,7 @@ let
>      platforms = platforms.unix;
>    };
>  
> -  cargoPatches = [ ./add-cargo-lock.patch ];
> +  cargoPatches = [];

We can drop this line completely.

(and drop `cargoPatches` from `inherit` two times below)
