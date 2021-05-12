From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-loop: init at version 0.12.2
Date: Wed, 12 May 2021 16:28:19 +0000
Message-ID: <122483.rc631207469@nixpkgs.nixlore.dev>
In-Reply-To: <122483.rc629717297@nixpkgs.nixlore.dev>
References: <122483@nixpkgs.nixlore.dev> <122483.rc629717297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122483#discussion_r631207469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27541,6 +27541,8 @@ in
>  
>    ledger-live-desktop = callPackage ../applications/blockchains/ledger-live-desktop { };
>  
> +  lightning-loop = callPackage ../applications/blockchains/lightning-loop.nix { };

Packages shouldn't be packaged like this and go into their own directory with default.nix.
