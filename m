From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunwait: 2020-10-26 -> 0.9.1
Date: Wed, 20 Sep 2023 16:05:03 +0000
Message-ID: <256267.rc1331875898@nixpkgs.nixlore.dev>
In-Reply-To: <256267.rc1331874291@nixpkgs.nixlore.dev>
References: <256267@nixpkgs.nixlore.dev> <256267.rc1331874291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256267#discussion_r1331875898
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sunwait/default.nix b/pkgs/applications/misc/sunwait/default.nix
> @@ -17,11 +17,11 @@ stdenv.mkDerivation {
> [...]
> +  meta = {
>      description = "Calculates sunrise or sunset times with civil, nautical, astronomical and custom twilights";
>      homepage = "https://github.com/risacher/sunwait";
> -    license = licenses.gpl3Only;
> -    maintainers = with maintainers; [ ];
> -    platforms = platforms.all;
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ ];

also feel free to add me into the maintainers list, better than having it empty and I'm happy to help maintain this.
