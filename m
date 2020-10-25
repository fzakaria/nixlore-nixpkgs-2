From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] kdeApplications: Use latest qt515 by default
Date: Sun, 25 Oct 2020 20:24:17 +0000
Message-ID: <101369.c716206415@nixpkgs.nixlore.dev>
In-Reply-To: <101369@nixpkgs.nixlore.dev>
References: <101369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101369#issuecomment-716206415
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   2. If I press enter on virtual keyboard then login screen is shown but it uses default theme and there is error message
> 
> 
> ```
> Login failed
> The current theme cannot be loaded due to the errors below, please select another theme.
> file:///run/current-system/sw/share/sddm/themes/breeze/Main.qml:24:1: plugin cannot be loaded for module "QtGraphicalEffects": The plugin '/nix/store/cxrlnws0arc6sgw08lz9ryyiknqcyvr3-qtgraphicaleffects-5.15.0/lib/qt-5.15.0/qml/QtGraphicalEffects/libqtgraphicaleffectsplugin.so' uses incompatible Qt library. (5.15.0) [release]'
> ```
> 

I can't trace this issue. It seems fine according to:

https://github.com/doronbehar/nixpkgs/blob/e6a26e35c886ecbbb8821679d2212fad6ef04391/pkgs/desktops/plasma-5/plasma-workspace/default.nix#L37-L39

And according to the dep-ver-consistent.nix script there are no incompatible versions used there, up to at least level 6.
