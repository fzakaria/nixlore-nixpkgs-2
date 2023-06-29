From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-free: init at 8.2.230124
Date: Thu, 29 Jun 2023 13:33:27 +0000
Message-ID: <217753.rc1246629476@nixpkgs.nixlore.dev>
In-Reply-To: <217753.patch.dc39c67665c0@nixpkgs.nixlore.dev>
References: <217753@nixpkgs.nixlore.dev> <217753.patch.dc39c67665c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217753#discussion_r1246629476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ida-free/default.nix b/pkgs/development/tools/analysis/ida-free/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +        $IDADIR/$bb \
> +        --set LD_LIBRARY_PATH "$IDADIR:${ldLibraryPath}" \
> +        --set QT_PLUGIN_PATH "$IDADIR/plugins/platforms"
> +    done
> +
> +    ln -s $IDADIR/ida64 $out/bin/ida64
> +
> +    cp $desktopItem/share/applications/* $out/share/applications

Use copy desktop items instead
