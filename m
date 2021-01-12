From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 4.23.0 -> 5.9.0
Date: Tue, 12 Jan 2021 11:58:28 +0000
Message-ID: <109090.rc555718048@nixpkgs.nixlore.dev>
In-Reply-To: <109090.patch.bbe300a6b82b@nixpkgs.nixlore.dev>
References: <109090@nixpkgs.nixlore.dev> <109090.patch.bbe300a6b82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109090#discussion_r555718048
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -57,7 +57,7 @@ mkDerivation rec {
>  
>    nativeBuildInputs = [ pkgconfig qmake removeReferencesTo ];
>  
> -  CALIBRE_PY3_PORT = builtins.toString pythonPackages.isPy3k;
> +  CALIBRE_PY3_PORT = builtins.toString python3Packages.isPy3k;

It looks a bit redundant...
