From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 3.6.2 -> 4.0
Date: Sun, 18 Dec 2022 12:36:05 +0000
Message-ID: <206614.rc1051592250@nixpkgs.nixlore.dev>
In-Reply-To: <206614.rc1051513953@nixpkgs.nixlore.dev>
References: <206614@nixpkgs.nixlore.dev> <206614.rc1051513953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206614#discussion_r1051592250
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/darwin.nix b/pkgs/applications/audio/musescore/darwin.nix
> @@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
>    sourceRoot = "${appName}.app";
>  
>    src = fetchurl {
> -    url =  "https://github.com/musescore/MuseScore/releases/download/v${concatStringsSep "." (take 3 versionComponents)}/MuseScore-${version}.dmg";
> +    url =  "https://github.com/musescore/MuseScore/releases/download/v${concatStringsSep "." (take 2 versionComponents)}/MuseScore-${version}.dmg";
>      sha256 = "sha256-lHckfhTTrDzaGwlbnZ5w0O1gMPbRmrmgATIGMY517l0=";

Yeah but I can’t build the derivation as I don’t have a Mac…
