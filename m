From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf: introduce new upstream versioning scheme
Date: Fri, 06 Oct 2023 08:06:53 +0000
Message-ID: <258409.rc1348385965@nixpkgs.nixlore.dev>
In-Reply-To: <258409.rc1348266574@nixpkgs.nixlore.dev>
References: <258409@nixpkgs.nixlore.dev> <258409.rc1348266574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258409#discussion_r1348385965
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24740,13 +24740,21 @@ with pkgs;
> [...]
> -  protobuf = protobuf3_24;
> -
> -  protobuf3_24 = callPackage ../development/libraries/protobuf/3.24.nix { };
> -  protobuf3_23 = callPackage ../development/libraries/protobuf/3.23.nix { };
> -  protobuf3_21 = callPackage ../development/libraries/protobuf/3.21.nix {
> +  protobuf = protobuf_24;
> +
> +  # C++ 4.24 runtime, Python 4.24 runtime

Then let's drop them.
