From: "liamdiprose" <liamdiprose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrythm: add path for fallback icons
Date: Wed, 21 Dec 2022 05:06:04 +0000
Message-ID: <206465.rc1053987397@nixpkgs.nixlore.dev>
In-Reply-To: <206465.rc1051592847@nixpkgs.nixlore.dev>
References: <206465@nixpkgs.nixlore.dev> <206465.rc1051592847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206465#discussion_r1053987397
X-GitHub-Login: liamdiprose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -160,6 +160,7 @@ stdenv.mkDerivation rec {
>    preFixup = ''
>      gappsWrapperArgs+=(
>        --prefix GSETTINGS_SCHEMA_DIR : "$out/share/gsettings-schemas/${pname}-${version}/glib-2.0/schemas/"
> +      --prefix XDG_DATA_DIRS : "${breeze-icons}/share/"

Thank you, this seems to compile a working binary too. 

Force-updated the PR branch.
