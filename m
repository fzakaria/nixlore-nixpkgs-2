From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmltermwidget: 2018-11-24 -> unstable-2022-01-09
Date: Fri, 21 Jul 2023 12:59:10 +0000
Message-ID: <244503.rc1270649102@nixpkgs.nixlore.dev>
In-Reply-To: <244503.patch.e0c84a025640@nixpkgs.nixlore.dev>
References: <244503@nixpkgs.nixlore.dev> <244503.patch.e0c84a025640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244503#discussion_r1270649102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qmltermwidget/default.nix b/pkgs/development/libraries/qmltermwidget/default.nix
> @@ -1,34 +1,43 @@
> [...]
> -                ++ lib.optional stdenv.isDarwin utmp;
> +  buildInputs = [
> +    qtbase
> +    qtquick1
> +    qtmultimedia
> +  ] ++ lib.optional stdenv.isDarwin utmp;
> +
>    nativeBuildInputs = [ qmake ];

also those two
