From: "prtzl" <prtzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stm32cubemx: add working desktop file
Date: Wed, 28 Jun 2023 19:18:47 +0000
Message-ID: <203422.rc1245661410@nixpkgs.nixlore.dev>
In-Reply-To: <203422.rc1192131524@nixpkgs.nixlore.dev>
References: <203422@nixpkgs.nixlore.dev> <203422.rc1192131524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203422#discussion_r1245661410
X-GitHub-Login: prtzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/stm32/stm32cubemx/default.nix b/pkgs/development/embedded/stm32/stm32cubemx/default.nix
> @@ -52,6 +54,19 @@ stdenv.mkDerivation rec {
>            $out/share/icons/hicolor/"$size"x"$size"/apps/${pname}.png
>        fi
>      done;
> +
> +    cat << EOF > $out/share/applications/stm32cubemx.desktop

Used `makeDesktopItem` instead.
