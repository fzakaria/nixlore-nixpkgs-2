From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: add wrapGAppsHook
Date: Wed, 09 Nov 2022 15:19:35 +0000
Message-ID: <200290.rc1018076368@nixpkgs.nixlore.dev>
In-Reply-To: <200290.rc1017805908@nixpkgs.nixlore.dev>
References: <200290@nixpkgs.nixlore.dev> <200290.rc1017805908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200290#discussion_r1018076368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -91,6 +92,7 @@ stdenv.mkDerivation rec {
>      pkg-config
>      python3
>      makeWrapper
> +    wrapGAppsHook

Disable automatic gapps wrapping and append it to makeWrapper. https://github.com/NixOS/nixpkgs/blob/3a73976c74cac8b4f4c8a061fef5b206d0fd1fea/doc/languages-frameworks/gnome.section.md#when-using-wrapgappshook-with-special-derivers-you-can-end-up-with-double-wrapped-binaries-ssec-gnome-common-issues-double-wrapped
