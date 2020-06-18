From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgpg-error fails to cross-compile
Date: Thu, 18 Jun 2020 16:21:49 +0000
Message-ID: <91016.c646139960@nixpkgs.nixlore.dev>
In-Reply-To: <91016@nixpkgs.nixlore.dev>
References: <91016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91016#issuecomment-646139960
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be not so sure that it wasn't #89219. Reverting 683004d092e6c4b5dc68d40684e8ecf65c87c1fc on top of `nixos-unstable` makes `pkgsCross.aarch64-multiplatform.libgpgerror` buildable for me.

According to [their release notes](https://git.gnupg.org/cgi-bin/gitweb.cgi?p=libgpg-error.git;a=blob;f=NEWS;h=4ec9b56a0a6f745ab9d59f0f5696abe2a82fa296;hb=HEAD) they had cross fixes in both `1.37` and `1.38`.
