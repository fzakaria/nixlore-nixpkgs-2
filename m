From: "dankamongmen" <dankamongmen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notcurses: init at 2.1.0
Date: Fri, 18 Dec 2020 17:36:00 +0000
Message-ID: <106993.c748222426@nixpkgs.nixlore.dev>
In-Reply-To: <106993@nixpkgs.nixlore.dev>
References: <106993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106993#issuecomment-748222426
X-GitHub-Login: dankamongmen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This worked on my ubuntu+nixpkgs and my NixOS machine. It probably should go into the maintainer's thought queue to support the QR code stuff (I'll never need it, but it is an advertised part of the code base) in the future.
> 
> This requires packaging libqrencode, right? I actually tried to do this locally but it appears that `notcurses` expects to find the library files relative to its own source directory..

no, that shouldn't be the case. on debian, i build against `libqrcodegen-dev`. on fedora, `libqrcodegen-devel`, etc. either way, the qrcodegen stuff is of pretty esoteric appeal.
