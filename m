From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeDesktopItem files aren't executable
Date: Sun, 26 Dec 2021 09:21:34 +0000
Message-ID: <152059.c1001136667@nixpkgs.nixlore.dev>
In-Reply-To: <152059@nixpkgs.nixlore.dev>
References: <152059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152059#issuecomment-1001136667
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing `makeDesktopItem` won't suffice, I'm afraid, though I don't have an estimate how large fraction would remain.  Maybe a stdenv-default hook similar to this one?
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/prune-libtool-files.sh
