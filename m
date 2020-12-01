From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-mk: wrap python scripts
Date: Tue, 01 Dec 2020 10:48:57 +0000
Message-ID: <105562.rc533314534@nixpkgs.nixlore.dev>
In-Reply-To: <105562.rc533254460@nixpkgs.nixlore.dev>
References: <105562@nixpkgs.nixlore.dev> <105562.rc533254460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105562#discussion_r533314534
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-mk/default.nix b/pkgs/development/arduino/arduino-mk/default.nix
> @@ -11,8 +11,16 @@ stdenv.mkDerivation rec {
>      sha256 = "0flpl97d2231gp51n3y4qvf3y1l8xzafi1sgpwc305vwc2h4dl2x";
>    };
>  
> -  phases = ["installPhase"];
> -  installPhase = "ln -s $src $out";
> +  nativeBuildInputs = with python2Packages; [ wrapPython ];

Done
