From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana: testnet cli init at 1.9.2
Date: Thu, 06 Jan 2022 20:58:43 +0000
Message-ID: <152055.rc779861075@nixpkgs.nixlore.dev>
In-Reply-To: <152055.rc779483565@nixpkgs.nixlore.dev>
References: <152055@nixpkgs.nixlore.dev> <152055.rc779483565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152055#discussion_r779861075
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30042,6 +30042,10 @@ with pkgs;
>  
>    sumokoin = callPackage ../applications/blockchains/sumokoin { boost = boost165; };
>  
> +  solana = callPackage ../applications/blockchains/solana {

> You're right here. I was wondering also what best to call it. Perhaps solana-cli ?

After some thought, I think it’s fine to call it `solana`; if we add more binaries to the same package later that shouldn’t break users who were using the package for just the `solana` binary.
