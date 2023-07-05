From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Wed, 05 Jul 2023 22:34:27 +0000
Message-ID: <241741.rc1253720875@nixpkgs.nixlore.dev>
In-Reply-To: <241741.rc1253720424@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.rc1253720424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1253720875
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.10.nix b/pkgs/development/compilers/zig/0.10.nix
> @@ -85,4 +86,6 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ aiotter andrewrk AndersonTorres ];
>      platforms = platforms.unix;
>    };
> +} // {
> +  pkgs = callPackage ../../../top-level/zig-packages.nix { };

also something might need to be done for this to be spliced correctly
