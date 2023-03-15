From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Wed, 15 Mar 2023 09:37:31 +0000
Message-ID: <221229.rc1136774865@nixpkgs.nixlore.dev>
In-Reply-To: <221229.patch.903f78ebde59@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.patch.903f78ebde59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1136774865
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35300,8 +35300,8 @@ with pkgs;
>  
>    angband = callPackage ../games/angband { };
>  
> -  anki = python39Packages.callPackage ../games/anki {
> -    inherit (darwin.apple_sdk.frameworks) CoreAudio;
> +  anki = callPackage ../games/anki {
> +    # inherit (darwin.apple_sdk.frameworks) CoreAudio;

Why not python39Packages.callPackage?

Also, why not regular python3?
