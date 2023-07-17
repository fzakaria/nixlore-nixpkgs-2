From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gridcoin-research: init at 5.4.5.0
Date: Mon, 17 Jul 2023 19:45:33 +0000
Message-ID: <242002.rc1265825076@nixpkgs.nixlore.dev>
In-Reply-To: <242002.rc1265638472@nixpkgs.nixlore.dev>
References: <242002@nixpkgs.nixlore.dev> <242002.rc1265638472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242002#discussion_r1265825076
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36446,6 +36446,10 @@ with pkgs;
>  
>    go-exploitdb = callPackage ../tools/security/go-exploitdb { };
>  
> +  gridcoin-research = libsForQt5.callPackage ../applications/blockchains/gridcoin-research {
> +    boost = boost17x;

Thanks, I missed that depreciation!
Committed suggested change
