From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charge-lnd: init at 0.1.2
Date: Wed, 26 May 2021 00:57:54 +0000
Message-ID: <124436.rc639329868@nixpkgs.nixlore.dev>
In-Reply-To: <124436.patch.43031a05d2e2@nixpkgs.nixlore.dev>
References: <124436@nixpkgs.nixlore.dev> <124436.patch.43031a05d2e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124436#discussion_r639329868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27831,6 +27831,8 @@ in
>  
>    btcpayserver = callPackage ../applications/blockchains/btcpayserver { };
>  
> +  charge-lnd = callPackage ../applications/blockchains/charge-lnd.nix { };

```suggestion
  charge-lnd = callPackage ../applications/blockchains/charge-lnd { };
```
