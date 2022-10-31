From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clutter: add darwin support
Date: Mon, 31 Oct 2022 23:29:44 +0000
Message-ID: <196849.rc1009953913@nixpkgs.nixlore.dev>
In-Reply-To: <196849.patch.6b93450a5c28@nixpkgs.nixlore.dev>
References: <196849@nixpkgs.nixlore.dev> <196849.patch.6b93450a5c28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196849#discussion_r1009953913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clutter-gtk/default.nix b/pkgs/development/libraries/clutter-gtk/default.nix
> @@ -19,6 +28,12 @@ stdenv.mkDerivation rec {
>    propagatedBuildInputs = [ clutter gtk3 ];
>    nativeBuildInputs = [ meson ninja pkg-config gobject-introspection ];
>  
> +  postPatch = ''
> +    # ld: malformed 32-bit x.y.z version number: =1

I have no clue what this comment is about. I assume it fixes some kind of error, right?
