From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost182: init at 1.82.0
Date: Mon, 24 Apr 2023 20:03:08 +0000
Message-ID: <227057.rc1175730134@nixpkgs.nixlore.dev>
In-Reply-To: <227057.rc1175728111@nixpkgs.nixlore.dev>
References: <227057@nixpkgs.nixlore.dev> <227057.rc1175728111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227057#discussion_r1175730134
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/boost-build/default.nix b/pkgs/development/tools/boost-build/default.nix
> @@ -14,7 +14,7 @@ let
>    defaultVersion = "4.4.1";
>  in
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {

Ah yes, a remnant of a previous attempt to fix this that I overlooked, thanks for calling this out!
