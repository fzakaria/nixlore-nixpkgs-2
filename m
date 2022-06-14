From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google API key used in Chromium (and Firefox) does not work
Date: Tue, 14 Jun 2022 22:25:14 +0000
Message-ID: <173758.c1155769443@nixpkgs.nixlore.dev>
In-Reply-To: <173758@nixpkgs.nixlore.dev>
References: <173758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173758#issuecomment-1155769443
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the Archlinux chromium maintainer Google does not seem to want to support distros any longer. Still waiting for feedback from the Gentoo folks.

> which suggests we shouldn't be using API keys in this manner.

We don't really have an option, and neither do other distros.

- https://github.com/archlinux/svntogit-packages/blob/packages/firefox/trunk/PKGBUILD#L32-L42
- https://gitweb.gentoo.org/repo/gentoo.git/tree/www-client/firefox/firefox-91.10.0.ebuild?id=9fd8fe1e9f76841532c8bf080a3c665b13071b65#n526
- https://salsa.debian.org/mozilla-team/firefox/-/blob/release/master/debian/google.key
