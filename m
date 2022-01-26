From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nwg-launchers: no icons shown
Date: Wed, 26 Jan 2022 17:11:09 +0000
Message-ID: <152761.c1022408984@nixpkgs.nixlore.dev>
In-Reply-To: <152761@nixpkgs.nixlore.dev>
References: <152761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152761#issuecomment-1022408984
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned on Matrix, the primary issue is that the package lacks librsvg [gdk-pixbuf loader](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-gdk-pixbuf-loaders).
