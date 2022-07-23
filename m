From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add gnome theme for qt6
Date: Sat, 23 Jul 2022 14:34:52 +0000
Message-ID: <182580.rc928130227@nixpkgs.nixlore.dev>
In-Reply-To: <182580.patch.16f0d689deae@nixpkgs.nixlore.dev>
References: <182580@nixpkgs.nixlore.dev> <182580.patch.16f0d689deae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182580#discussion_r928130227
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/adwaita-qt/default.nix b/pkgs/data/themes/adwaita-qt/default.nix
> @@ -26,15 +29,22 @@ mkDerivation rec {
>    nativeBuildInputs = [
>      cmake
>      ninja
> +  ] ++ lib.optionals useQt6 [
> +    wrapQtAppsHook

Why this? There are no programs.
