From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana: testnet cli init at 1.9.2
Date: Thu, 06 Jan 2022 14:04:00 +0000
Message-ID: <152055.rc779567949@nixpkgs.nixlore.dev>
In-Reply-To: <152055.rc779483565@nixpkgs.nixlore.dev>
References: <152055@nixpkgs.nixlore.dev> <152055.rc779483565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152055#discussion_r779567949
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

I called the package name "solana-testnet-cli". I had some hesitations about adding testnet in the name. I was wondering if perhaps we should also add the mainnet which is on a different version. I thought about starting with testnet so I could test it, then later on adding mainnet when I was confident that all is running as expected.
