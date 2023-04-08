From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: mark meta.broken if cross
Date: Sat, 08 Apr 2023 05:21:19 +0000
Message-ID: <225123.c1500795419@nixpkgs.nixlore.dev>
In-Reply-To: <225123@nixpkgs.nixlore.dev>
References: <225123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225123#issuecomment-1500795419
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The biggest stumbling block is emacs' "dumper", which fundamentally requires executing `hostPlatform` code in order to create the dump image.

In case anybody's curious: gentoo comes closest to cross-compiling emacs, but it still requires the user to run a "finish up the build process" script (which generates the dump) on the `hostPlatform`:

https://gitweb.gentoo.org/repo/gentoo.git/tree/app-editors/emacs/emacs-30.0.9999.ebuild#n532
