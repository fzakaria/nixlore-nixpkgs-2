From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmerfem: 8.4 -> 9.0
Date: Sun, 26 Dec 2021 18:44:12 +0000
Message-ID: <152250.rc775273783@nixpkgs.nixlore.dev>
In-Reply-To: <152250.patch.cc690c83f43c@nixpkgs.nixlore.dev>
References: <152250@nixpkgs.nixlore.dev> <152250.patch.cc690c83f43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152250#discussion_r775273783
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/elmerfem/default.nix b/pkgs/applications/science/physics/elmerfem/default.nix
> @@ -32,15 +32,11 @@ stdenv.mkDerivation rec {
> [...]
> -  ];
> -
>    meta = with lib; {
>      homepage = "https://elmerfem.org/";
>      description = "A finite element software for multiphysical problems";
>      platforms = platforms.unix;
> -    maintainers = [ maintainers.wulfsta ];
> +    maintainers = [ maintainers.wulfsta maintainers.broke ];

If you want to add yourself as a maintainer change this to `with maintainers; [ broke wulfsta ];` to keep things ordered and less verbose.
