From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] coreutils: Disable SEEK_HOLE due to corruption
Date: Wed, 27 Oct 2021 18:52:40 +0000
Message-ID: <143097.rc737756214@nixpkgs.nixlore.dev>
In-Reply-To: <143097.rc737739686@nixpkgs.nixlore.dev>
References: <143097@nixpkgs.nixlore.dev> <143097.rc737739686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143097#discussion_r737756214
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation (rec {
>      sha256 = "sha256-zjCs30pBvFuzDdlV6eqnX6IWtOPesIiJ7TJDPHs7l84=";
>    };
>  
> -  patches = [ ./fix-chmod-exit-code.patch ]
> +  patches = [ ./fix-chmod-exit-code.patch ./disable-seek-hole.patch ]

Not see https://debbugs.gnu.org/cgi/bugreport.cgi?bug=51433 which contains more  info?
