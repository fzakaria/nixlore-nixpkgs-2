From: "nxg" <nxg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lilypond build may need FONTCONFIG configuration
Date: Mon, 01 May 2023 17:16:05 +0000
Message-ID: <209525.c1529971165@nixpkgs.nixlore.dev>
In-Reply-To: <209525@nixpkgs.nixlore.dev>
References: <209525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209525#issuecomment-1529971165
X-GitHub-Login: nxg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, _that_ got my fans going...

    $ nix --extra-experimental-features nix-command\ flakes shell '.#lilypond'
    $ lilypond --version
    GNU LilyPond 2.24.1 (running Guile 2.2)

    Copyright (c) 1996--2023 by
      Han-Wen Nienhuys <hanwen@xs4all.nl>
      Jan Nieuwenhuizen <janneke@gnu.org>
      and others.

    This program is free software.  It is covered by the GNU General Public
    License and you are welcome to change it and/or distribute copies of it
    under certain conditions.  Invoke as `lilypond --warranty' for more
    information.
    $

So success, I think!

To avoid ambiguity, I've attached the actual [default.nix.gz](https://github.com/NixOS/nixpkgs/files/11366818/default.nix.gz) that worked.
