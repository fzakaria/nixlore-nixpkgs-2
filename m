From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.1.1 -> 29.2.0
Date: Thu, 29 Apr 2021 10:54:44 +0000
Message-ID: <120930.rc622939790@nixpkgs.nixlore.dev>
In-Reply-To: <120930.rc622674650@nixpkgs.nixlore.dev>
References: <120930@nixpkgs.nixlore.dev> <120930.rc622674650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120930#discussion_r622939790
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -1,29 +1,57 @@
> [...]
> +  libPath = lib.makeLibraryPath [
> +    ffmpeg
> +    libpulseaudio
> +  ];
>    gtkVersion = if withGTK3 then "3" else "2";
> -
> -in stdenv.mkDerivation rec {
> +in

![grafik](https://user-images.githubusercontent.com/23431373/116540029-ea7f7500-a8e9-11eb-96da-c57f97a911e4.png)
