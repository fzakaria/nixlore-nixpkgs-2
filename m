From: "mehmooda" <mehmooda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Mon, 06 Jun 2022 11:59:48 +0000
Message-ID: <168413.c1147370500@nixpkgs.nixlore.dev>
In-Reply-To: <168413@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#issuecomment-1147370500
X-GitHub-Login: mehmooda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If file is now in stdenv does this mean that it can be removed from mingw [stdenv/cross](https://github.com/NixOS/nixpkgs/blob/766f5ffb761bc916ea0f270f472d04ab30664d52/pkgs/stdenv/cross/default.nix#L88)?
