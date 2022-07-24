From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME_42_=E2=86=92_43?=
Date: Sun, 24 Jul 2022 13:29:10 +0000
Message-ID: <182618.rc928258330@nixpkgs.nixlore.dev>
In-Reply-To: <182618.rc928256276@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev> <182618.rc928256276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618#discussion_r928258330
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-initial-setup/default.nix b/pkgs/desktops/gnome/core/gnome-initial-setup/default.nix
> @@ -77,11 +78,12 @@ stdenv.mkDerivation rec {
>      libnma
>      libpwquality
>      librest
> +    librest_1_0

Have not looked into it yet. Most likely it is in `Requires` of some other dependency, I just added it temporarily to make it build and forgot to add a TODO comment.
