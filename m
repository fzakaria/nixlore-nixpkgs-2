From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libosmium:_2.16.0_=E2=86=92_2.17.0?=
Date: Tue, 27 Apr 2021 21:32:00 +0000
Message-ID: <120921.rc621615886@nixpkgs.nixlore.dev>
In-Reply-To: <120921.patch.bb0df45c45c4@nixpkgs.nixlore.dev>
References: <120921@nixpkgs.nixlore.dev> <120921.patch.bb0df45c45c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120921#discussion_r621615886
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libosmium/default.nix b/pkgs/development/libraries/libosmium/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "2.17.0";
>  
>    src = fetchFromGitHub {
>      owner = "osmcode";
>      repo = "libosmium";
>      rev = "v${version}";
> -    sha256 = "1na51g6xfm1bx0d0izbg99cwmqn0grp0g41znn93xnhs202qnb2h";
> +    sha256 = "sha256-q938WA+vJDqGVutVzWdEP7ujDAmfj3vluliomVd0om0=";

Yet another format for the hash? :eyes:
