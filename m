From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Telegram client (tdesktop) shows most text in monospace
Date: Sat, 10 Jul 2021 18:51:07 +0000
Message-ID: <129733.c877686064@nixpkgs.nixlore.dev>
In-Reply-To: <129733@nixpkgs.nixlore.dev>
References: <129733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129733#issuecomment-877686064
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on a package right now that's having the same issue. This package is a wrapped appimage, I just rebased against master and the issue is still here so I don't think the fontconfig change fixed it?

this is the package btw:
https://github.com/neonfuz/nixpkgs/blob/slippi-bin/pkgs/misc/emulators/slippi-bin/default.nix
