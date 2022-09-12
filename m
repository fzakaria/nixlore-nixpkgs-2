From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: broken adwaita-dark for Qt apps
Date: Mon, 12 Sep 2022 19:19:29 +0000
Message-ID: <146837.c1244211178@nixpkgs.nixlore.dev>
In-Reply-To: <146837@nixpkgs.nixlore.dev>
References: <146837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146837#issuecomment-1244211178
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just notice that technically it's still broken,
but in a different way.  qt5.platformTheme of gnome
seems to set the file chooser to GTK+ and the parent program
would crash if not properly wrapped.
