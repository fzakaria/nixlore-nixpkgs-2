From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imv: 4.1.0 -> 4.2.0
Date: Sun, 03 Jan 2021 12:57:55 +0000
Message-ID: <108309.c753613262@nixpkgs.nixlore.dev>
In-Reply-To: <108309@nixpkgs.nixlore.dev>
References: <108309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108309#issuecomment-753613262
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You beat me to it: I have just been working on this: https://github.com/rnhmjoj/nixpkgs/commit/f288f7ac25e.

> imv prints a warning from the tiff backend everytime a non tiff file
is opened: Is this normal? Seems harmless enough though.

It doesn't in 4.1.0, it's probably a bug but imv seems to work just fine.

> Should we make backends configurable / optional? I readded some

I would, but It doesn't look like they can be configured at all: the readme says most are optional but meson seems to require them all: maybe it's a bug in the build system. In any case, I would make X11/wayland configurable: you can pick from my commit if you want.
