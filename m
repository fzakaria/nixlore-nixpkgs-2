From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: 2.3.1 -> 3.0.2
Date: Sat, 25 Nov 2023 22:16:51 +0000
Message-ID: <258567.c1826431284@nixpkgs.nixlore.dev>
In-Reply-To: <258567@nixpkgs.nixlore.dev>
References: <258567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258567#issuecomment-1826431284
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so i did use this for 3 days. Works perfectly. I think this is ready for merge.
> 
> Not sure if we should patch out the "gnome-background" stuff. gnome users might want to rely on it. We better should report upstream, that there are users without gnome.

not sure what u meant by `gnome users might want to rely on it`, i meant there's no need to touch it (in newsflash, not gnome, i assume it would work if you installed newsflash from flatpak, not nix) unless this error in log makes u mad.

basically newsflash tries to use that new gnome api that (currently?) is available only for apps from flatpak. it can just be ignored :p
