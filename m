From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Bibata cursors update
Date: Wed, 08 Dec 2021 00:49:33 +0000
Message-ID: <149496.rc764469225@nixpkgs.nixlore.dev>
In-Reply-To: <149496.patch.b8fbdc885254@nixpkgs.nixlore.dev>
References: <149496@nixpkgs.nixlore.dev> <149496.patch.b8fbdc885254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149496#discussion_r764469225
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/bibata-cursors/default.nix b/pkgs/data/icons/bibata-cursors/default.nix
> @@ -1,51 +1,54 @@
> [...]
> +stdenv.mkDerivation rec {
>    pname = "bibata-cursors";
> -  version = "0.4.2";
> +  version = "1.1.2";
>  
>    src = fetchFromGitHub {
> -    owner = "KaizIqbal";
> +    owner = "ful1e5";

Seems like the user changed its nickname, because https://github.com/KaizIqbal/Bibata_Cursor points to https://github.com/ful1e5/Bibata_Cursor.
