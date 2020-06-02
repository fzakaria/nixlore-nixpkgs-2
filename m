From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klavaro: 3.08 -> 3.10
Date: Tue, 02 Jun 2020 12:52:29 +0000
Message-ID: <89352.rc433850791@nixpkgs.nixlore.dev>
In-Reply-To: <89352.patch.9a36fe96a518@nixpkgs.nixlore.dev>
References: <89352@nixpkgs.nixlore.dev> <89352.patch.9a36fe96a518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89352#discussion_r433850791
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/klavaro/default.nix b/pkgs/games/klavaro/default.nix
> @@ -17,14 +17,19 @@ stdenv.mkDerivation rec {
> [...]
>      description = "Just another free touch typing tutor program";
>      homepage = "http://klavaro.sourceforge.net/";
> -    license = stdenv.lib.licenses.gpl3Plus;
> -    platforms = stdenv.lib.platforms.linux;
> -    maintainers = [stdenv.lib.maintainers.mimame];
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ mimame ];

Would you consider adding yourself as a maintainer?
