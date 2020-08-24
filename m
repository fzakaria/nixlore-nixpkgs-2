From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: fix dynamic library loading, wrap for cross-compilation
Date: Mon, 24 Aug 2020 09:13:47 +0000
Message-ID: <95692.c679009476@nixpkgs.nixlore.dev>
In-Reply-To: <95692@nixpkgs.nixlore.dev>
References: <95692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95692#issuecomment-679009476
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed a second commit that wraps the compiler for cross-compilation, but at the moment I don't have access to the right hardware to test cross-compilation.

This adds `nim-unwrapped` and `nim-stdlib` to the top-level of nixpkgs, which can be overridden in overlays to affect the final `nim` wrapper.
