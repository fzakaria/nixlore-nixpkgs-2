From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charge-lnd: init at 0.1.2
Date: Wed, 26 May 2021 10:32:48 +0000
Message-ID: <124436.rc639600994@nixpkgs.nixlore.dev>
In-Reply-To: <124436.rc639329868@nixpkgs.nixlore.dev>
References: <124436@nixpkgs.nixlore.dev> <124436.rc639329868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124436#discussion_r639600994
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27831,6 +27831,8 @@ in
>  
>    btcpayserver = callPackage ../applications/blockchains/btcpayserver { };
>  
> +  charge-lnd = callPackage ../applications/blockchains/charge-lnd.nix { };

Well not every one but it seems to be the prevailing style, fair enough. Fixed in bce3e72.
