From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-2 -> 7.1.0-4
Date: Tue, 27 Jul 2021 10:07:52 +0000
Message-ID: <130547.c887385092@nixpkgs.nixlore.dev>
In-Reply-To: <130547@nixpkgs.nixlore.dev>
References: <130547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130547#issuecomment-887385092
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mh, that's bad. Latest version in the [source the PerlMagick derivation in Nixpkgs uses](https://www.cpan.org/authors/id/J/JC/JCRISTY/) is 7.0.11-1, so strictly following the Imagemagick version seems impractical here. Or we manage to use the IM github repo for PerlMagick, but the author seems to run some extra steps before releasing the PerlMagick tarball.

I could try to become maintainer for PerlMagick, but I'm afraid I couldn't do anything but updating the package and see if it still builds. The perl ecosystem is a complete miracle for me and I'm not too willing to go into that rabbit hole atm.
