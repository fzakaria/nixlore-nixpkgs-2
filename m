From: "Astavie" <Astavie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: 0.13.0 -> dev-2023-05
Date: Tue, 13 Jun 2023 10:04:58 +0000
Message-ID: <202665.rc1227871562@nixpkgs.nixlore.dev>
In-Reply-To: <202665.rc1227813189@nixpkgs.nixlore.dev>
References: <202665@nixpkgs.nixlore.dev> <202665.rc1227813189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202665#discussion_r1227871562
X-GitHub-Login: Astavie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/odin/default.nix b/pkgs/development/compilers/odin/default.nix
> @@ -38,6 +45,7 @@ in stdenv.mkDerivation rec {
>      mkdir -p $out/bin
>      cp odin $out/bin/odin
>      cp -r core $out/bin/core
> +    cp -r vendor $out/bin/vendor

As they are folders I do not believe they can cause name collisions, correct? And indeed, these are required to be next to the executable for odin to function properly.
