From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.7 -> 0.3.9
Date: Wed, 12 Aug 2020 01:02:51 +0000
Message-ID: <95223.rc468946627@nixpkgs.nixlore.dev>
In-Reply-To: <95223.rc468904085@nixpkgs.nixlore.dev>
References: <95223@nixpkgs.nixlore.dev> <95223.rc468904085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95223#discussion_r468946627
X-GitHub-Login: jtojnar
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

See https://github.com/NixOS/nixpkgs/pull/93725/files#diff-cdeb3c763b3e2a37c5abe1b54fa8290eR54
