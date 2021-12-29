From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.0.2 -> 3.1.3
Date: Wed, 29 Dec 2021 01:42:31 +0000
Message-ID: <152273.rc776122370@nixpkgs.nixlore.dev>
In-Reply-To: <152273.patch.747d2ec39cbe@nixpkgs.nixlore.dev>
References: <152273@nixpkgs.nixlore.dev> <152273.patch.747d2ec39cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152273#discussion_r776122370
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -166,15 +174,19 @@ stdenv.mkDerivation rec {
> [...]
>    doCheck = false; # Test fails
>  
>    meta = with lib; {
>      description = "Sound editor with graphical UI";
> -    homepage = "https://www.audacityteam.org/";
> +    homepage = "https://www.audacityteam.org";
> +    changelog = "https://github.com/audacity/audacity/releases";
>      license = licenses.gpl2Plus;

https://github.com/audacity/audacity/commit/f6c44839aea9c78137ca5d8520bd488ad2c9252c
