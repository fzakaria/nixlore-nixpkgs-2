From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Thu, 25 Nov 2021 11:30:46 +0000
Message-ID: <141883.rc756807921@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r756807921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -389,24 +398,22 @@ qtbaseDrv = stdenv.mkDerivation rec {
>      ''-${if libmysqlclient != null then "plugin" else "no"}-sql-mysql''
>      ''-${if postgresql != null then "plugin" else "no"}-sql-psql''
>  
> -    "-make libs"
> -    "-make tools"
> +    "-make" "libs"
> +    "-make" "tools"

Does that make a difference? It shouldn't.
