From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Sun, 11 Jun 2023 04:42:47 +0000
Message-ID: <229551.rc1225704509@nixpkgs.nixlore.dev>
In-Reply-To: <229551.rc1219971724@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev> <229551.rc1219971724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#discussion_r1225704509
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/r2modman/default.nix b/pkgs/games/r2modman/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +    (cd public/icons
> +      for img in *png; do
> +        dimensions=''${img#favicon-}
> +        dimensions=''${dimensions%.png}
> +        mkdir -p $out/share/icons/hicolor/$dimensions/apps
> +        cp $img $out/share/icons/hicolor/$dimensions/apps/${pname}.png
> +      done)

Fixed.
