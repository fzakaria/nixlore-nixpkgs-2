From: "mikepii" <mikepii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-server: 2.0-1148 -> 2.0-1169
Date: Tue, 29 Nov 2022 01:02:40 +0000
Message-ID: <203540.rc1034199098@nixpkgs.nixlore.dev>
In-Reply-To: <203540.patch.0f17b394ab4d@nixpkgs.nixlore.dev>
References: <203540@nixpkgs.nixlore.dev> <203540.patch.0f17b394ab4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203540#discussion_r1034199098
X-GitHub-Login: mikepii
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

Is this digest format okay? It previously started with `sha256-` and looked like base64, and I copied this from the error output when building with the previous value, but the error output showed both the previous value and the new value in this other format.
