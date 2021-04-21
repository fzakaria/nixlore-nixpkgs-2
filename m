From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mar1d: 0.2.0 -> 0.3.0
Date: Wed, 21 Apr 2021 03:38:19 +0000
Message-ID: <119979.rc617177951@nixpkgs.nixlore.dev>
In-Reply-To: <119979.rc617058579@nixpkgs.nixlore.dev>
References: <119979@nixpkgs.nixlore.dev> <119979.rc617058579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119979#discussion_r617177951
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mar1d/default.nix b/pkgs/games/mar1d/default.nix
> @@ -62,9 +39,9 @@ stdenv.mkDerivation rec {
> [...]
>        You must view the world as mario does, as a one dimensional line.
>      '';
> -    homepage = "https://github.com/olynch/fp_mario";
> +    homepage = "https://mar1d.com";
>      license = licenses.agpl3;
>      maintainers = with maintainers; [ taeer ];
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.unix;

so "unix" essentially just means `linux ++ darwin` right now? I'm fine with it being either `unix` or `linux ++ darwin`, i just don't want to misrepresent things.
