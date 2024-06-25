From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minimal/bootstrappable Linux stdenv
Date: Tue, 25 Jun 2024 15:14:13 +0000
Message-ID: <123095.c2189229900@nixpkgs.nixlore.dev>
In-Reply-To: <123095@nixpkgs.nixlore.dev>
References: <123095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123095#issuecomment-2189229900
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the initial post of the issue covers that. We could live with a large bootstrap tarball containing a relatively modern copy of gcc/clang/zig but that's then what we have to trust completely.

The objective is to have an auditable bootstrap from the smallest and most understandable binary blob.

The bootstrap process from `hex0` is a bit arduous but that's also simply what it takes to rebuild to world from scratch.
That's not to say the current process can not be simplified further but there will always be a long process to get from a tiny mostly readable binary to a modern gcc/clang suite.
