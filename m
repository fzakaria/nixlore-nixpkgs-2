From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tageditor: init at 3.3.10, tagparser: init at 9.4.0
Date: Sun, 31 Jan 2021 09:08:24 +0000
Message-ID: <107167.rc567393584@nixpkgs.nixlore.dev>
In-Reply-To: <107167.patch.aeab74df016d@nixpkgs.nixlore.dev>
References: <107167@nixpkgs.nixlore.dev> <107167.patch.aeab74df016d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107167#discussion_r567393584
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tagparser/default.nix b/pkgs/development/libraries/tagparser/default.nix
> @@ -22,7 +23,7 @@ stdenv.mkDerivation rec {
>      cpp-utilities zlib
>    ];
>  
> -  meta = with stdenv.lib; {
> +  meta = with pkgg.lib; {

`pkgg` → `pkgs`.
