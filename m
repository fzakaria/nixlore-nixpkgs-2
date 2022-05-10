From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.4.6 -> 31.0.0
Date: Tue, 10 May 2022 20:50:44 +0000
Message-ID: <172384.rc869669159@nixpkgs.nixlore.dev>
In-Reply-To: <172384.patch.0ae3ed37c198@nixpkgs.nixlore.dev>
References: <172384@nixpkgs.nixlore.dev> <172384.patch.0ae3ed37c198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172384#discussion_r869669159
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -139,14 +141,9 @@ stdenv.mkDerivation rec {
> [...]
> +    # Install official branding stuff
>      desktop-file-install --dir=$out/share/applications \
>        ./palemoon/branding/official/palemoon.desktop
> -
> -    # Install official branding icons
>      for iconname in default{16,22,24,32,48,256} mozicon128; do
>        n=''${iconname//[^0-9]/}
>        size=$n"x"$n

The official branding wasn't moved out of these paths like in v30, yay.
