From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: 27.2 -> 28.1
Date: Thu, 14 Apr 2022 12:47:04 +0000
Message-ID: <168076.c1099149758@nixpkgs.nixlore.dev>
In-Reply-To: <168076@nixpkgs.nixlore.dev>
References: <168076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168076#issuecomment-1099149758
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went on Repology and looked up how other distributions package 28.1:
- Additional `nativecomp` package:
  - [Arch Linux](https://archlinux.org/packages/extra/x86_64/emacs-nativecomp/)
  - [Parabola](https://www.parabola.nu/packages/extra/x86_64/emacs-nativecomp/)

- `nativecomp` not enabled:
  - [Alpine Linux](https://git.alpinelinux.org/aports/commit/?id=887111c90ed3b96d749f719e630b7f9e9619c03d)
  - [Solus](https://dev.getsol.us/source/emacs/browse/master/package.yml)
  - [Gentoo](https://gitweb.gentoo.org/repo/gentoo.git/tree/app-editors/emacs/emacs-28.1.ebuild#n43) (USE flag is disabled by default)
  - [FreeBSD](https://www.freshports.org/editors/emacs) (Look for `NATIVECOMP=off`)
  
I'm still a bit uncertain over that if we should enable it by default or not. I think having a separate package could be the safest bet for the time being.
