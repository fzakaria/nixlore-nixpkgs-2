From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of `pinentry` with "curses" flavour fails with due to missing `cairo-xlib` package
Date: Sat, 29 May 2021 18:53:02 +0000
Message-ID: <124753.c850882372@nixpkgs.nixlore.dev>
In-Reply-To: <124753@nixpkgs.nixlore.dev>
References: <124753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124753#issuecomment-850882372
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SCOTT-HAMILTON your test imports X11 explicitly, I run in a non-graphical environment where this import does not exist.

If the program depends on X11 libs, shouldn't the derivation have them declared?
