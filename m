From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.3.10.1
Date: Fri, 14 Oct 2022 20:44:56 +0000
Message-ID: <190730.rc996134849@nixpkgs.nixlore.dev>
In-Reply-To: <190730.patch.c880756e73d6@nixpkgs.nixlore.dev>
References: <190730@nixpkgs.nixlore.dev> <190730.patch.c880756e73d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190730#discussion_r996134849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -84,17 +89,19 @@ stdenv.mkDerivation rec {
>      python3.pkgs.sphinx
>      texi2html
>      wrapGAppsHook
> -    cmake
> +    cmake # put cmake at the end to make sure meson is used

We should rather use ``dontUseCmakeConfigure``
