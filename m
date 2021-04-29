From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.1.1 -> 29.2.0
Date: Thu, 29 Apr 2021 21:41:06 +0000
Message-ID: <120930.rc623421460@nixpkgs.nixlore.dev>
In-Reply-To: <120930.rc622674650@nixpkgs.nixlore.dev>
References: <120930@nixpkgs.nixlore.dev> <120930.rc622674650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120930#discussion_r623421460
X-GitHub-Login: AndersonTorres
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

 Two letters in a lone line? This is a bit strange to me. Maybe I will talk about it to the nixpkgs-fmt developers.
