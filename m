From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add xfce team
Date: Tue, 07 Dec 2021 23:09:15 +0000
Message-ID: <147797.rc764429593@nixpkgs.nixlore.dev>
In-Reply-To: <147797.rc758664157@nixpkgs.nixlore.dev>
References: <147797@nixpkgs.nixlore.dev> <147797.rc758664157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147797#discussion_r764429593
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-datetime-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-datetime-plugin/default.nix
> @@ -26,6 +26,5 @@ mkXfceDerivation {
>  
>    meta = with lib; {
>      description = "Shows the date and time in the panel, and a calendar appears when you left-click on it";

Maybe it should be possible to add a plugin-specific maintainer,
without being part of `teams.xfce.members` nor responsible for all `mkXfceDerivation` invocations.
Hiding `maintainers` might be a hindrance for future plugin-specific maintainers.
