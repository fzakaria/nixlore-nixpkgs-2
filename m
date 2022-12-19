From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages using NIXOS_OZONE_WL need wayland dep.
Date: Mon, 19 Dec 2022 13:30:14 +0000
Message-ID: <206744.c1357674336@nixpkgs.nixlore.dev>
In-Reply-To: <206744@nixpkgs.nixlore.dev>
References: <206744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206744#issuecomment-1357674336
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Croissong you're overriding the old rpath
`rpath = old.rpath ++ super.lib.makeLibraryPath ...`
