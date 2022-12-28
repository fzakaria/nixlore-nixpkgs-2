From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5Packages.okular: add option to build without qtspeech
Date: Wed, 28 Dec 2022 19:44:59 +0000
Message-ID: <207723.rc1058555220@nixpkgs.nixlore.dev>
In-Reply-To: <207723.rc1057448271@nixpkgs.nixlore.dev>
References: <207723@nixpkgs.nixlore.dev> <207723.rc1057448271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207723#discussion_r1058555220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/okular.nix b/pkgs/applications/kde/okular.nix
> @@ -27,6 +29,8 @@ mkDerivation {
>        --replace InitialPreference=3 InitialPreference=1
>    '';
>  
> +  cmakeFlags = lib.optional withSpeech "-DFORCE_NOT_REQUIRED_DEPENDENCIES=Qt5TextToSpeech";

I fixed that already
