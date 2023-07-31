From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackvoxel: init at 2.5
Date: Mon, 31 Jul 2023 06:23:08 +0000
Message-ID: <242445.rc1278837026@nixpkgs.nixlore.dev>
In-Reply-To: <242445.rc1271473854@nixpkgs.nixlore.dev>
References: <242445@nixpkgs.nixlore.dev> <242445.rc1271473854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242445#discussion_r1278837026
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/blackvoxel/default.nix b/pkgs/games/blackvoxel/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "Blackvoxel";
> +    rev = "2.5";
> +    hash = "sha256-Uj3TfxAsLddsPiWDcLKjpduqvgVjnESZM4YPHT90YYY=";
> +  };
> +
> +  buildFlags = [ "BV_DATA_LOCATION_DIR=$(out)/data" ];
> +
> +  installFlags = [ "doinstall=true BV_DATA_INSTALL_DIR=$(out)/data BV_BINARY_INSTALL_DIR=$(out)/bin" ];

Is this convention written anywhere ? I've read some parts of the nixpkgs manual and the CONTRIBUTING file.
