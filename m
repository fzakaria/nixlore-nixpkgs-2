From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.7 -> 0.3.9
Date: Tue, 11 Aug 2020 22:39:44 +0000
Message-ID: <95223.rc468904085@nixpkgs.nixlore.dev>
In-Reply-To: <95223.patch.6aa91cfbbd64@nixpkgs.nixlore.dev>
References: <95223@nixpkgs.nixlore.dev> <95223.patch.6aa91cfbbd64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95223#discussion_r468904085
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -33,16 +33,16 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "pipewire";
> -  version = "0.3.7";
> +  version = "0.3.9";
>  
> -  outputs = [ "out" "lib" "dev" "doc" ];
> +  outputs = [ "out" "dev" "doc" ];

There seems to some sort of cycle forming if `lib` is an output.
