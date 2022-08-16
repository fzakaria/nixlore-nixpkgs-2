From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix index out of bounds reading RPATH
Date: Tue, 16 Aug 2022 13:34:33 +0000
Message-ID: <186889.rc946786130@nixpkgs.nixlore.dev>
In-Reply-To: <186889.rc946779567@nixpkgs.nixlore.dev>
References: <186889@nixpkgs.nixlore.dev> <186889.rc946779567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186889#discussion_r946786130
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
> @@ -18,6 +18,9 @@ stdenv.mkDerivation rec {
>      hash = "sha256-x2c4c9RSrNWGqEngio4ArW7dJjW0gg+8nqBwPcR721k=";
>    };
>  
> +  # Fix index out of bounds reading RPATH (cherry-picked from 0.10-dev)

As discussed above, no, due to conflict.
