From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-17 -> 7.1.0-19
Date: Mon, 27 Dec 2021 11:56:59 +0000
Message-ID: <152298.c1001532270@nixpkgs.nixlore.dev>
In-Reply-To: <152298@nixpkgs.nixlore.dev>
References: <152298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152298#issuecomment-1001532270
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Yes, I'd always prefer to build from a git source, as upstream tarballs sometimes have some preprocessing applied to them. I use the derivations in Nixpkgs heavily to test patches to upstream and that get's harder if the build process for a git repo is different than the one for the tarball.

Edit: So in the next bump I'd just switch it back, no biggo.
