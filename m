From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.conf not being generated
Date: Thu, 12 Nov 2020 19:35:50 +0000
Message-ID: <103609.c726296171@nixpkgs.nixlore.dev>
In-Reply-To: <103609@nixpkgs.nixlore.dev>
References: <103609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103609#issuecomment-726296171
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a bug, but by design. Please set `services.xserver.exportConfiguration`. You can actually see the config if you look at the files in /etc/lightdm, their nix store path will be referenced.
