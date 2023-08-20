From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] etlegacy: fix and refactor
Date: Sun, 20 Aug 2023 16:01:20 +0000
Message-ID: <250249.rc1299399763@nixpkgs.nixlore.dev>
In-Reply-To: <250249.rc1299335948@nixpkgs.nixlore.dev>
References: <250249@nixpkgs.nixlore.dev> <250249.rc1299335948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250249#discussion_r1299399763
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
> @@ -1,138 +1,134 @@
> [...]
> +    ln -s ${pak0} $out/lib/etlegacy/etmain/pak0.pk3
> +    ln -s ${pak1} $out/lib/etlegacy/etmain/pak1.pk3
> +    ln -s ${pak2} $out/lib/etlegacy/etmain/pak2.pk3
> +
> +    makeWrapper $out/lib/etlegacy/etl.* $out/bin/etl
> +    makeWrapper $out/lib/etlegacy/etlded.* $out/bin/etlded
> +
> +    rm -rf $out/share/applications/com.etlegacy.ETLegacy.x86_64.desktop

You're right, I've skipped the `x86_64` in the filename, going to make an adjustment.
