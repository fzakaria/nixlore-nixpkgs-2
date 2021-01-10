From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3x vs Python3xFull # interpreter does not know about replaced/stripped pacakges of minimal python called pkgs.python38
Date: Sun, 10 Jan 2021 19:49:06 +0000
Message-ID: <108840.c757533078@nixpkgs.nixlore.dev>
In-Reply-To: <108840@nixpkgs.nixlore.dev>
References: <108840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108840#issuecomment-757533078
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a reason - closure size, and that's documented in the nixpkgs Python section: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#missing-tkinter-module-standard-library.

As explained there as well, getting an environment with tkinter, or any other python package is super simple. Adding tkinter (and its dependencies) by default is most likely not expected by nixpkgs users and would be observed as a regression.

I'm tempted this (and the other related issues) are a "works as designed", but let's wait for @FRidh 's answer.
