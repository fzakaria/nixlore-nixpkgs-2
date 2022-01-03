From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Mon, 03 Jan 2022 16:17:56 +0000
Message-ID: <152936.rc777572267@nixpkgs.nixlore.dev>
In-Reply-To: <152936.patch.96ade2d878f2@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.patch.96ade2d878f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r777572267
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
> @@ -0,0 +1,215 @@
> [...]
> +in stdenv.mkDerivation {
> +  inherit pname version src;
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=OFF"
> +    "-DCITRA_USE_BUNDLED_SDL2=OFF"
> +    "-DCITRA_USE_BUNDLED_QT=OFF"
> +    "-DCITRA_USE_BUNDLED_FFMPEG=OFF"
> +    "-DCMAKE_BUILD_TYPE=Release"

I believe this is implicitly set already.
