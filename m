From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove various packages from nativeBuildInputs
Date: Thu, 31 Mar 2022 18:42:54 +0000
Message-ID: <166605.rc839916964@nixpkgs.nixlore.dev>
In-Reply-To: <166605@nixpkgs.nixlore.dev>
References: <166605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166605#discussion_r839916964
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ocenaudio/default.nix b/pkgs/applications/audio/ocenaudio/default.nix
> @@ -24,7 +24,6 @@ stdenv.mkDerivation rec {
>      qt5.wrapQtAppsHook
>      libjack2
>      libpulseaudio
> -    bzip2

This looks like it might be using autopatchelf hook and the dependencies are just misplaced.
