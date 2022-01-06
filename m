From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana: testnet cli init at 1.9.2
Date: Thu, 06 Jan 2022 21:03:11 +0000
Message-ID: <152055.rc779863507@nixpkgs.nixlore.dev>
In-Reply-To: <152055.rc779483565@nixpkgs.nixlore.dev>
References: <152055@nixpkgs.nixlore.dev> <152055.rc779483565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152055#discussion_r779863507
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30042,6 +30042,10 @@ with pkgs;
>  
>    sumokoin = callPackage ../applications/blockchains/sumokoin { boost = boost165; };
>  
> +  solana = callPackage ../applications/blockchains/solana {

how about having `solana-mainnet` and `solana-testnet` then ? It seems more transparent for end users. Otherwise they have to look up versions and what they mean.
