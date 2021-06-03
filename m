From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf: 3.16.0 -> 3.17.3
Date: Thu, 03 Jun 2021 10:45:39 +0000
Message-ID: <125446.rc644688062@nixpkgs.nixlore.dev>
In-Reply-To: <125446.patch.5a53419e234f@nixpkgs.nixlore.dev>
References: <125446@nixpkgs.nixlore.dev> <125446.patch.5a53419e234f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125446#discussion_r644688062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17548,8 +17548,9 @@ in
> [...]
>  
> -  protobuf = protobuf3_16;
> +  protobuf = protobuf3_17;
>  
> +  protobuf3_17 = callPackage ../development/libraries/protobuf/3.17.nix { };
>    protobuf3_16 = callPackage ../development/libraries/protobuf/3.16.nix { };
>    protobuf3_15 = callPackage ../development/libraries/protobuf/3.15.nix { };
>    protobuf3_14 = callPackage ../development/libraries/protobuf/3.14.nix { };

We can probably drop 3.14 now.
