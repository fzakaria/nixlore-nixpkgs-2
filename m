From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Tue, 28 Jun 2022 12:21:52 +0000
Message-ID: <178171.rc908412312@nixpkgs.nixlore.dev>
In-Reply-To: <178171.rc908410258@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev> <178171.rc908410258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#discussion_r908412312
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/srcs.nix b/pkgs/development/libraries/qt-6/srcs.nix
> @@ -1,262 +1,262 @@
> [...]
> +    version = "6.3.1";
>      src = fetchurl {
> -      url = "${mirror}/official_releases/qt/6.3/6.3.0/submodules/qtpositioning-everywhere-src-6.3.0.tar.xz";
> -      sha256 = "0vi3123pa9pc4xqh6rgxwz40xvvl4w0x09fn6kdld8s5nbv51vg9";
> -      name = "qtpositioning-everywhere-src-6.3.0.tar.xz";
> +      url = "${mirror}/official_releases/qt/6.3/6.3.1/submodules/qtpositioning-everywhere-src-6.3.1.tar.xz";
> +      sha256 = "0v78wamvdw02kf9rq7m5v24q2g6jmgq4ch0fnfa014p1r978wy06";
> +      name = "qtpositioning-everywhere-src-6.3.1.tar.xz";

> looks like some dependency is not declared
so i have to restart the build multiple times

That sounds like a nix bug, I remember seeing the same symptom in an unrelated issue report: https://github.com/NixOS/nixpkgs/issues/178653
