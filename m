From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 02:24:36 +0000
Message-ID: <189539.rc962088542@nixpkgs.nixlore.dev>
In-Reply-To: <189539@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962088542
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyfin/web.nix b/pkgs/servers/jellyfin/web.nix
> @@ -62,6 +34,5 @@ stdenv.mkDerivation rec {
>      homepage = "https://jellyfin.org/";
>      license = licenses.gpl2Plus;
>      maintainers = with maintainers; [ nyanloutre minijackson purcell jojosch ];
> -    platforms = nodejs.meta.platforms;

Note to self: set this by default in `buildNpmPackage`.
