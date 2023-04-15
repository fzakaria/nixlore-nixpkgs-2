From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hex-a-hop: init at 1.1.0
Date: Sat, 15 Apr 2023 11:41:45 +0000
Message-ID: <224248.rc1167481783@nixpkgs.nixlore.dev>
In-Reply-To: <224248.patch.8c0bb7730ea7@nixpkgs.nixlore.dev>
References: <224248@nixpkgs.nixlore.dev> <224248.patch.8c0bb7730ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224248#discussion_r1167481783
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hex-a-hop/default.nix b/pkgs/games/hex-a-hop/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    sha256 = "sha256-Vh/1wwRmC2eSD/+mk1Oqt7EX4a4k++nUAbWQD2P2hNA=";
> +  };
> +
> +  desktop = fetchurl {
> +    # Fetched from e67385078e4f248a3877ee1066613d231c0d0eee, remove in the next version when the file is included
> +    url = "https://sourceforge.net/p/hexahop/code/ci/e67385078e4f248a3877ee1066613d231c0d0eee/tree/data/hex-a-hop.desktop?format=raw";
> +    sha256 = "sha256-j6gKRq+8b1NDwP1WcCaScfmwNxAl78CfK6pemROrRak=";
> +  };

If you fetchgit from sourceforge rather than using the tarballs, the debian directory is included and you could simply copy it.
