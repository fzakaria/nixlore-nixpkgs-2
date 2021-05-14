From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marwaita: 9.1 -> 9.2
Date: Fri, 14 May 2021 16:04:22 +0000
Message-ID: <122739.rc632634393@nixpkgs.nixlore.dev>
In-Reply-To: <122739.rc631151528@nixpkgs.nixlore.dev>
References: <122739@nixpkgs.nixlore.dev> <122739.rc631151528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122739#discussion_r632634393
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/marwaita/default.nix b/pkgs/data/themes/marwaita/default.nix
> @@ -8,7 +8,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "marwaita";
> -  version = "9.1";
> +  version = "9.2";
>  
>    src = fetchFromGitHub {
>      owner = "darkomarko42";

Comparing 9.1 and 9.2 shows that they are the same: https://github.com/darkomarko42/Marwaita/compare/9.1...9.2
So my intent with this PR is just to use the latest version number.
