From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Fri, 25 Nov 2022 14:01:32 +0000
Message-ID: <202015.rc1032482380@nixpkgs.nixlore.dev>
In-Reply-To: <202015.rc1032144499@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.rc1032144499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1032482380
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
> @@ -121,19 +128,23 @@ let
> [...]
> +        {
> +          deps = [ self.qtbase.dev ];
> +          substitutions = {
> +            inherit debug;
> +            fix_qmake_libtool = ./hooks/fix-qmake-libtool.sh;
> +          };
> +        } ./hooks/qmake-hook.sh;
>      };

Done.
