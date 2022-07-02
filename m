From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] u001-font: init at unstable-2016-08-01
Date: Sat, 02 Jul 2022 06:11:39 +0000
Message-ID: <179732.rc912326270@nixpkgs.nixlore.dev>
In-Reply-To: <179732.rc912325659@nixpkgs.nixlore.dev>
References: <179732@nixpkgs.nixlore.dev> <179732.rc912325659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179732#discussion_r912326270
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/u001/default.nix b/pkgs/data/fonts/u001/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    cp u001-bol.ttf $TTF_DIR/U001-Bold.ttf
> +    cp u001-bolita.ttf $TTF_DIR/U001-BoldItalic.ttf
> +    cp u001con-reg.ttf $TTF_DIR/U001Condensed-Regular.ttf
> +    cp u001con-ita.ttf $TTF_DIR/U001Condensed-Italic.ttf
> +    cp u001con-bol.ttf $TTF_DIR/U001Condensed-Bold.ttf
> +    cp u001con-bolita.ttf $TTF_DIR/U001Condensed-BoldItalic.ttf
> +
> +    cp Copying.AFPL.txt $DOC_DIR

IMHO the only justifiable exceptions should be

1. the build script shipped with the source code installs the license file; and/or
2. the license file is used by the program in runtime (think on an ABOUT button)
