From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arc_unpacker: 2019-01-28 -> 2021-05-17, add darwin build
Date: Mon, 17 May 2021 19:18:55 +0000
Message-ID: <123393.rc633800683@nixpkgs.nixlore.dev>
In-Reply-To: <123393.rc633784157@nixpkgs.nixlore.dev>
References: <123393@nixpkgs.nixlore.dev> <123393.rc633784157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123393#discussion_r633800683
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/arc_unpacker/default.nix b/pkgs/tools/archivers/arc_unpacker/default.nix
> @@ -58,5 +52,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/vn-tools/arc_unpacker";
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ midchildan ];
> +    platforms = platforms.linux ++ platforms.darwin;

Added that.
