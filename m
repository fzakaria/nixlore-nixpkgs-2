From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-language-server: fix missing JDK in PATH
Date: Mon, 21 Mar 2022 10:09:46 +0000
Message-ID: <164568.rc830934094@nixpkgs.nixlore.dev>
In-Reply-To: <164568.rc830930118@nixpkgs.nixlore.dev>
References: <164568@nixpkgs.nixlore.dev> <164568.rc830930118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164568#discussion_r830934094
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kotlin-language-server/default.nix b/pkgs/development/tools/kotlin-language-server/default.nix
> @@ -18,13 +18,18 @@ stdenv.mkDerivation rec {
>    '';
>  
>    nativeBuildInputs = [ unzip gradle ];
> -  buildInputs = [ openjdk11 gradle ];
> +  buildInputs = [ openjdk11 gradle makeWrapper ];

Done.
