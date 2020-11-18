From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: create sage team
Date: Wed, 18 Nov 2020 20:17:41 +0000
Message-ID: <104083.rc526391968@nixpkgs.nixlore.dev>
In-Reply-To: <104083.rc525658988@nixpkgs.nixlore.dev>
References: <104083@nixpkgs.nixlore.dev> <104083.rc525658988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104083#discussion_r526391968
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glpk/default.nix b/pkgs/development/libraries/glpk/default.nix
> @@ -72,7 +73,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.gnu.org/software/glpk/";
>      license = stdenv.lib.licenses.gpl3Plus;
>  
> -    maintainers = with stdenv.lib.maintainers; [ bjg timokau ];
> +    maintainers = with lib.maintainers; [ bjg ] ++ teams.sage.members;

Oh, I had assumed `teams` was an attribute of `maintainers`, not of `lib` directly. Thanks!
