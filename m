From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 3.6.1 -> 3.6.2
Date: Thu, 11 Mar 2021 09:43:46 +0000
Message-ID: <115883.rc592208309@nixpkgs.nixlore.dev>
In-Reply-To: <115883.patch.29c9c68adf35@nixpkgs.nixlore.dev>
References: <115883@nixpkgs.nixlore.dev> <115883.patch.29c9c68adf35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115883#discussion_r592208309
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -8,13 +8,13 @@
> [...]
> +  version = "3.6.2";
>  
>    src = fetchFromGitHub {
>      owner = "musescore";
>      repo = "MuseScore";
>      rev = "v${version}";
> -    sha256 = "sha256-21ZI5rsc05ZWEyM0LeFr+212YViLYveZZBvVpskh8iA=";
> +    hash = "sha256-GBGAD/qdOhoNfDzI+O0EiKgeb86GFJxpci35T6tZ+2s=";

I didn't know it's possible to use the `hash` attribute
