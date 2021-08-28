From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.baobab: use strictDeps
Date: Sat, 28 Aug 2021 20:35:36 +0000
Message-ID: <136058.rc697915209@nixpkgs.nixlore.dev>
In-Reply-To: <136058.patch.832e3f971ebf@nixpkgs.nixlore.dev>
References: <136058@nixpkgs.nixlore.dev> <136058.patch.832e3f971ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136058#discussion_r697915209
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/baobab/default.nix b/pkgs/desktops/gnome/core/baobab/default.nix
> @@ -26,24 +26,26 @@ stdenv.mkDerivation rec {
> [...]
>      wrapGAppsHook
> -    python3
>    ];
>  
>    buildInputs = [
>      gtk3
>      libhandy
> -    glib

glib should still remain, even though it is propagated from gtk3.
