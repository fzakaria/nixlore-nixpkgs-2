From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Switch from PipeWire 0.2 to the current 0.3.x releases
Date: Sun, 07 Mar 2021 13:33:55 +0000
Message-ID: <114979.rc589031250@nixpkgs.nixlore.dev>
In-Reply-To: <114979.rc589020214@nixpkgs.nixlore.dev>
References: <114979@nixpkgs.nixlore.dev> <114979.rc589020214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114979#discussion_r589031250
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -161,7 +161,7 @@ in stdenv.mkDerivation {
>  
>    buildCommand = let
>      browserBinary = "${chromiumWV}/libexec/chromium/chromium";
> -    libPath = lib.makeLibraryPath [ libva pipewire_0_2 ];

Yup, the old version of Mutter used by Pantheon uses 0.2. The current version used by GNOME uses 0.3, obviously.
