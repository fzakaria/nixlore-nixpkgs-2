From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: enable debug info
Date: Wed, 24 Nov 2021 17:20:51 +0000
Message-ID: <146961.c978078297@nixpkgs.nixlore.dev>
In-Reply-To: <146961@nixpkgs.nixlore.dev>
References: <146961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146961#issuecomment-978078297
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's because of the Meson version being too old, and QEMU using its internal version instead of our patched version.  I've opened https://github.com/NixOS/nixpkgs/pull/147210 to make sure this never happens by accident, and I'll make sure we have the right version of Meson before we upgrade QEMU.

So with that all sorted out, we can go ahead with this, and we won't be at risk of rpath regressions.  So this is ready for review.
