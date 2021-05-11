From: "ProofOfKeags" <ProofOfKeags@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-loop: init at version 0.12.2
Date: Tue, 11 May 2021 18:22:44 +0000
Message-ID: <122483.rc630421340@nixpkgs.nixlore.dev>
In-Reply-To: <122483.rc629717297@nixpkgs.nixlore.dev>
References: <122483@nixpkgs.nixlore.dev> <122483.rc629717297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122483#discussion_r630421340
X-GitHub-Login: ProofOfKeags
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27541,6 +27541,8 @@ in
>  
>    ledger-live-desktop = callPackage ../applications/blockchains/ledger-live-desktop { };
>  
> +  lightning-loop = callPackage ../applications/blockchains/lightning-loop.nix { };

This does not match the way that lnd was done. And this change to the expression will not work without a corresponding adjustment in the filestructure of the actual loop expression.
