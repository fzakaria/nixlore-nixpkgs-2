From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: add wrapGAppsHook
Date: Fri, 17 Nov 2023 03:00:47 +0000
Message-ID: <200290.rc1396635769@nixpkgs.nixlore.dev>
In-Reply-To: <200290.rc1017805908@nixpkgs.nixlore.dev>
References: <200290@nixpkgs.nixlore.dev> <200290.rc1017805908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200290#discussion_r1396635769
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -91,6 +92,7 @@ stdenv.mkDerivation rec {
>      pkg-config
>      python3
>      makeWrapper
> +    wrapGAppsHook

I guess my attempt doesn't work according to https://github.com/NixOS/nixpkgs/pull/267963#issuecomment-1815644365, would you please have a look?
