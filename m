From: "ProofOfKeags" <ProofOfKeags@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightning-pool: init at version 0.4.1
Date: Tue, 11 May 2021 18:24:00 +0000
Message-ID: <122485.rc630422180@nixpkgs.nixlore.dev>
In-Reply-To: <122485.rc629717021@nixpkgs.nixlore.dev>
References: <122485@nixpkgs.nixlore.dev> <122485.rc629717021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122485#discussion_r630422180
X-GitHub-Login: ProofOfKeags
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27541,6 +27541,8 @@ in
>  
>    ledger-live-desktop = callPackage ../applications/blockchains/ledger-live-desktop { };
>  
> +  lightning-pool = callPackage ../applications/blockchains/lightning-pool.nix { };

Same here as with loop. This is not the way that lnd was done. I am happy to do as you ask but I was going based off of how I saw other related packages in the file tree.
