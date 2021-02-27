From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjfx-modular-sdk, openjfx-sdk: add OpenJFX SDK
Date: Sat, 27 Feb 2021 17:35:08 +0000
Message-ID: <114559.rc584164299@nixpkgs.nixlore.dev>
In-Reply-To: <114559.patch.3cb1d6633361@nixpkgs.nixlore.dev>
References: <114559@nixpkgs.nixlore.dev> <114559.patch.3cb1d6633361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114559#discussion_r584164299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/11.nix b/pkgs/development/compilers/openjdk/openjfx/11.nix
> @@ -67,47 +67,73 @@ let
> [...]
> +
> +    installPhase = ''
> +      cp -r build/sdk $out
> +    '';
> +
> +    meta = with lib; {
> +      homepage = "http://openjdk.java.net/projects/openjfx/";
> +      license = licenses.gpl2;

gpl2Only or gpl2Plus?
