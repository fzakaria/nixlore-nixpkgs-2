From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: 31.0.3p1 -> 33.0.3
Date: Thu, 03 Nov 2022 17:55:08 +0000
Message-ID: <196144.rc1013238187@nixpkgs.nixlore.dev>
In-Reply-To: <196144.rc1003646721@nixpkgs.nixlore.dev>
References: <196144@nixpkgs.nixlore.dev> <196144.rc1003646721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196144#discussion_r1013238187
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -9,11 +9,11 @@ in
> [...]
>    pname = "android-tools";
> -  version = "31.0.3p1";
> +  version = "33.0.3";
>  
>    src = fetchurl {
>      url = "https://github.com/nmeum/android-tools/releases/download/${version}/android-tools-${version}.tar.xz";
> -    sha256 = "1f2svy381r798hjinrc2xiwz13gkkqxfill343zvv8jqkn8rzxhf";
> +    sha256 = "sha256-jOF02reB1d69Ke0PllciMfd3vuGbjvPBZ+M9PqdnC8U=";

Posted the conundrum here: https://discourse.nixos.org/t/disallow-sri-hashes-in-sha256-attributes/22976
