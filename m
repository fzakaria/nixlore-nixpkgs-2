From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_16: 1.16.2 -> 1.16.3
Date: Fri, 16 Apr 2021 13:40:50 +0000
Message-ID: <119482.rc614846608@nixpkgs.nixlore.dev>
In-Reply-To: <119482.rc614797220@nixpkgs.nixlore.dev>
References: <119482@nixpkgs.nixlore.dev> <119482.rc614797220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119482#discussion_r614846608
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.16.nix b/pkgs/development/compilers/go/1.16.nix
> @@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "https://dl.google.com/go/go${version}.src.tar.gz";
> -    sha256 = "1sl33wkhp6pi9f15f6khp5a7l7xwmpc3sp1zmji8pjr3g8l19jip";
> +    sha256 = "sha256-spjSnekjbKR6Aj44IxO8wtLu0x36cGtgoEEDzoOnGiU=";

`nix-update` generates the `sha256-` prefixed hashes
