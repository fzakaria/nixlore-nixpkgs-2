From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.tophat not working
Date: Fri, 15 Dec 2023 00:03:35 +0000
Message-ID: <194524.c1857029983@nixpkgs.nixlore.dev>
In-Reply-To: <194524@nixpkgs.nixlore.dev>
References: <194524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194524#issuecomment-1857029983
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The following addition to my `configuration.nix` has worked for me on Xorg, but not on Wayland:
> 
> ```
> services.xserver.desktopManager.gnome.sessionPath = [ 
>   pkgs.libgtop
> ];
> ```
> 
> (via [#30022 (comment)](https://github.com/NixOS/nixpkgs/issues/30022#issuecomment-334570296))

Doing this results in a new error:
`Gio.IOErrorEnum: Fehler beim Holen der Informationen für Datei »/usr/local«: No such file or directory`
