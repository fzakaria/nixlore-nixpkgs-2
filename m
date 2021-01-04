From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zdoom: refactor
Date: Mon, 04 Jan 2021 09:48:22 +0000
Message-ID: <108299.rc551211355@nixpkgs.nixlore.dev>
In-Reply-To: <108299.rc551178238@nixpkgs.nixlore.dev>
References: <108299@nixpkgs.nixlore.dev> <108299.rc551178238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108299#discussion_r551211355
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/zdoom/zdbsp.nix b/pkgs/games/zdoom/zdbsp.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
>      description = "ZDoom's internal node builder for DOOM maps";
>      homepage = "https://zdoom.org/wiki/ZDBSP";
>      license = licenses.gpl2Plus;
> -    maintainers = with maintainers; [ertes];
> -    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ertes ];

@Lassulus would you like to be added to `zdbsp` maintainers, since you already are a maintainer for `zdoom`?
