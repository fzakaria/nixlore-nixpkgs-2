From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sun, 27 Nov 2022 19:37:24 +0000
Message-ID: <201859.r1195046335@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#pullrequestreview-1195046335
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, did we ever considering patching `python27` for the few actual valid use cases for it (as a build dependency vs runtime dependency?).

It seems there is at least one company actively supporting Python 2.7 security issues, and while their support is paid [the code is open](https://github.com/ActiveState/cpython/tree/2.7). Also, [Arch Linux does patch their package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=python2#n42), so it should be relatively straightforward to port the patches to nixpkgs.
