From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] translatelocally: update, fix aarch64, add model pkgs
Date: Tue, 12 Dec 2023 10:47:16 +0000
Message-ID: <258261.rc1423813898@nixpkgs.nixlore.dev>
In-Reply-To: <258261.rc1423481540@nixpkgs.nixlore.dev>
References: <258261@nixpkgs.nixlore.dev> <258261.rc1423481540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258261#discussion_r1423813898
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/translatelocally-models/default.nix b/pkgs/misc/translatelocally-models/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +        sha256 = checksum;
> +      };
> +      dontUnpack = true;
> +
> +      installPhase = ''
> +        TARGET="$out/share/translateLocally/models"
> +        mkdir -p "$TARGET"
> +        tar -xzf "$src" -C "$TARGET"

Applied and amended :+1:
