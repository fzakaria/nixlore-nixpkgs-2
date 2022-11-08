From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix for darwin build.
Date: Tue, 08 Nov 2022 20:17:07 +0000
Message-ID: <200145.rc1017074722@nixpkgs.nixlore.dev>
In-Reply-To: <200145.patch.568398e3381b@nixpkgs.nixlore.dev>
References: <200145@nixpkgs.nixlore.dev> <200145.patch.568398e3381b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200145#discussion_r1017074722
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/uhdm/default.nix b/pkgs/applications/science/logic/uhdm/default.nix
> @@ -33,12 +48,6 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  prePatch = ''
> -    substituteInPlace CMakeLists.txt --replace \
> -    'capnp compile' \
> -    'capnp compile --src-prefix=''${GENDIR}/..'
> -  '';
> -

Why is this not necessary anymore?
