From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf: 3.16.0 -> 3.17.3
Date: Sat, 19 Jun 2021 23:49:52 +0000
Message-ID: <125446.rc654853876@nixpkgs.nixlore.dev>
In-Reply-To: <125446.rc644688062@nixpkgs.nixlore.dev>
References: <125446@nixpkgs.nixlore.dev> <125446.rc644688062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125446#discussion_r654853876
X-GitHub-Login: marsam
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

yes, I think we can drop most of these versions. I'm going to address it in another PR
