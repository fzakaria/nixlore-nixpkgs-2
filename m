From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Miscellaneous metadata updates
Date: Wed, 31 Mar 2021 21:49:41 +0000
Message-ID: <118172.rc605243157@nixpkgs.nixlore.dev>
In-Reply-To: <118172.patch.782643cb09fe@nixpkgs.nixlore.dev>
References: <118172@nixpkgs.nixlore.dev> <118172.patch.782643cb09fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118172#discussion_r605243157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/super-tux-kart/default.nix b/pkgs/games/super-tux-kart/default.nix
> @@ -128,5 +128,6 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl2Plus;
>      maintainers = with maintainers; [ pyrolagus peterhoeg ];
>      platforms = with platforms; linux;
> +    changelog = "https://raw.githubusercontent.com/supertuxkart/stk-code/${version}/CHANGELOG.md";

Please link github.com.
