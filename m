From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimc: rectify meta.license
Date: Sat, 23 Jan 2021 16:49:37 +0000
Message-ID: <110539.rc563173592@nixpkgs.nixlore.dev>
In-Reply-To: <110539.rc563172200@nixpkgs.nixlore.dev>
References: <110539@nixpkgs.nixlore.dev> <110539.rc563172200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110539#discussion_r563173592
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
> @@ -33,7 +33,16 @@ in mkDerivation rec {
> [...]
>      '';
>      platforms = platforms.linux;
> -    license = licenses.lgpl21Plus;
> +    license = with licenses; [
> +      # Per https://github.com/MultiMC/MultiMC5/blob/develop/COPYING.md
> +      asl20
> +      lgpl21Plus
> +      lgpl3Plus

Also this is a claim based on the [COPYING](https://github.com/MultiMC/MultiMC5/blob/0.6.11/COPYING.md#pack200) file for that version not on my own analysis.
