From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 3.6.2 -> 4.0
Date: Sun, 18 Dec 2022 15:02:17 +0000
Message-ID: <206614.rc1051618400@nixpkgs.nixlore.dev>
In-Reply-To: <206614.rc1051513953@nixpkgs.nixlore.dev>
References: <206614@nixpkgs.nixlore.dev> <206614.rc1051513953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206614#discussion_r1051618400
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

Nevermind, I used `nix store prefetch-file`, sorry…
