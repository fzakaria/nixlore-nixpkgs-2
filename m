From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charge-lnd: init at 0.1.2
Date: Wed, 26 May 2021 09:36:17 +0000
Message-ID: <124436.rc639562209@nixpkgs.nixlore.dev>
In-Reply-To: <124436.rc639329868@nixpkgs.nixlore.dev>
References: <124436@nixpkgs.nixlore.dev> <124436.rc639329868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124436#discussion_r639562209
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

That only works if charge-lnd were a directory with default.nix in it - is that the suggestion?
