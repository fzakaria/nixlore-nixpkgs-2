From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-server: 2.0-1148 -> 2.0-1169
Date: Tue, 29 Nov 2022 16:51:59 +0000
Message-ID: <203540.rc1035011322@nixpkgs.nixlore.dev>
In-Reply-To: <203540.rc1034199098@nixpkgs.nixlore.dev>
References: <203540@nixpkgs.nixlore.dev> <203540.rc1034199098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203540#discussion_r1035011322
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation {
>  
>    src = fetchurl {
>      url = "https://download.roonlabs.com/updates/production/RoonServer_linuxx64_${urlVersion}.tar.bz2";
> -    hash = "sha256-TTewFN2VsBcoGwBwZ4wWRQd68nF0sfNHAcAOiyK/bd8=";
> +    hash = "sha256:1v8w7nlma233xlagzawvrk5kmb50mw8g05cyz8xa2a1qsv7a8hsv";

That's a bit weird, what version of Nix are you using?
