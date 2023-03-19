From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] KDE Gear: 22.12 -> 23.04
Date: Sun, 19 Mar 2023 20:38:55 +0000
Message-ID: <221733.rc1141465178@nixpkgs.nixlore.dev>
In-Reply-To: <221733.rc1141464929@nixpkgs.nixlore.dev>
References: <221733@nixpkgs.nixlore.dev> <221733.rc1141464929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221733#discussion_r1141465178
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kdeconnect-kde.nix b/pkgs/applications/kde/kdeconnect-kde.nix
> @@ -55,6 +58,7 @@ mkDerivation {
>      qtquickcontrols2
>      qtx11extras
>      wayland
> +    wayland-protocols

That's wayland-scanner but this is probably out of scope for this PR, as cross is very likely broken all over for KDE stuff.
