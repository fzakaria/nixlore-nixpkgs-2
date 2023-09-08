From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldacbt: Mark as littleEndian-only
Date: Fri, 08 Sep 2023 13:51:37 +0000
Message-ID: <253986.rc1319901175@nixpkgs.nixlore.dev>
In-Reply-To: <253986.patch.37fd4294fdba@nixpkgs.nixlore.dev>
References: <253986@nixpkgs.nixlore.dev> <253986.patch.37fd4294fdba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253986#discussion_r1319901175
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ldacbt/default.nix b/pkgs/development/libraries/ldacbt/default.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
>      description = "AOSP libldac dispatcher";
>      homepage    = "https://github.com/EHfive/ldacBT";
>      license     = licenses.asl20;
> -    platforms   = platforms.all;
> +    platforms   = platforms.littleEndian;

Please add a comment clarifying the situation.
