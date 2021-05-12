From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marwaita: 9.1 -> 9.2
Date: Wed, 12 May 2021 16:14:38 +0000
Message-ID: <122739.rc631195446@nixpkgs.nixlore.dev>
In-Reply-To: <122739.rc631151528@nixpkgs.nixlore.dev>
References: <122739@nixpkgs.nixlore.dev> <122739.rc631151528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122739#discussion_r631195446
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

Upstream just increased the version number, keeping the same source revision as of version 9.1
