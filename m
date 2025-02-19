From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: tmpreaper
Date: Wed, 19 Feb 2025 13:09:01 +0000
Message-ID: <220699.c2668608735@nixpkgs.nixlore.dev>
In-Reply-To: <220699@nixpkgs.nixlore.dev>
References: <220699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220699#issuecomment-2668608735
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, are you still interested in having this packages in nixpkgs? I saw your request by chance in https://www.youtube.com/watch?v=6Le0IbPRzOE and I couldn't help but notice it's still open...

I've written a derivation for it and it seems to work. I don't maintain anything in nixpkgs right now but I am willing to help you out if you are still interested. The problem is, I don't see a lot of usage in this package and it might be too niche for the [Package guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package), considering it only has 23 annual downloads on brew and 12 votes on the AUR...

It has been packaged for a couple of formats before though:
- ftp://www.oss4aix.org/SPECS/tmpreaper-1.6.13-1.spec
- https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=tmpreaper
- https://cgit.freebsd.org/ports/tree/sysutils/tmpreaper/Makefile
- https://github.com/Homebrew/homebrew-core/blob/master/Formula/t/tmpreaper.rb
- https://github.com/macports/macports-ports/blob/master/sysutils/tmpreaper/Portfile
- https://gitlab.com/liguros/liguros-repo/-/blob/develop/app-admin/tmpreaper/tmpreaper-1.6.17.ebuild
- https://gitlab.com/liguros/liguros-repo/-/blob/stable/app-admin/tmpreaper/tmpreaper-1.6.17.ebuild
- https://gitweb.gentoo.org/repo/gentoo.git/tree/app-admin/tmpreaper/tmpreaper-1.6.17.ebuild

Source: [repology](https://repology.org/project/tmpreaper/information)
