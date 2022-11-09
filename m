From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: add wrapGAppsHook
Date: Wed, 09 Nov 2022 11:18:56 +0000
Message-ID: <200290.rc1017805908@nixpkgs.nixlore.dev>
In-Reply-To: <200290.patch.8cd3c0da9f77@nixpkgs.nixlore.dev>
References: <200290@nixpkgs.nixlore.dev> <200290.patch.8cd3c0da9f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200290#discussion_r1017805908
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

Now we double wrap, right?
