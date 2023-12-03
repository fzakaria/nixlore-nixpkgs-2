From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `aseprite-unfree` breaks Gnome thumbnail generation for images
Date: Sun, 03 Dec 2023 00:27:44 +0000
Message-ID: <242540.c1837291640@nixpkgs.nixlore.dev>
In-Reply-To: <242540@nixpkgs.nixlore.dev>
References: <242540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242540#issuecomment-1837291640
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that Nautilus support for thumbnailers is incompatible with NixOS choice of not providing binaries in `/usr`. I'm OK with removing Aseprite thumbnailer until there is a better fix for Nautilus (`rm -rf $out/share/thumbnailers` in aseprite's `postInstall`).
