From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arc_unpacker: 2019-01-28 -> 2021-05-17, add darwin build
Date: Tue, 18 May 2021 11:25:08 +0000
Message-ID: <123393.rc634285998@nixpkgs.nixlore.dev>
In-Reply-To: <123393.rc634271881@nixpkgs.nixlore.dev>
References: <123393@nixpkgs.nixlore.dev> <123393.rc634271881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123393#discussion_r634285998
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/arc_unpacker/default.nix b/pkgs/tools/archivers/arc_unpacker/default.nix
> @@ -51,12 +45,14 @@ stdenv.mkDerivation rec {
> [...]
> +  doCheck = !stdenv.isAarch64;
>  
>    meta = with lib; {
>      description = "A tool to extract files from visual novel archives";
>      homepage = "https://github.com/vn-tools/arc_unpacker";
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ midchildan ];
> +    platforms = platforms.unix ++ platforms.windows;

done
