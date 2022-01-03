From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadbeef/plugins: add the gnome-mmkeys plugin
Date: Mon, 03 Jan 2022 17:15:01 +0000
Message-ID: <153352.c1004235056@nixpkgs.nixlore.dev>
In-Reply-To: <153352@nixpkgs.nixlore.dev>
References: <153352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153352#issuecomment-1004235056
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will stop working in next GNOME release: https://www.hadess.net/2021/10/psa-gnome-settings-daemons-mediakeys.html
> 
> The recommended replacement is MPRIS, which is implemented by `deadbeefPlugins.mpris2` plug-in.

TIL!  That's a bummer, though, since I actually use both MPRIS and media keys -- the latter to, well, control music playback in a rodent-free way.  Or is there a way to do that through MPRIS somehow?  EDIT nvm, the ability to bind custom keys is not going away and there's `playerctl`.
