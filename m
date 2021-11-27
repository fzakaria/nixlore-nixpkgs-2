From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A call for Darwin maintainers
Date: Sat, 27 Nov 2021 23:16:23 +0000
Message-ID: <145230.c980804493@nixpkgs.nixlore.dev>
In-Reply-To: <145230@nixpkgs.nixlore.dev>
References: <145230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145230#issuecomment-980804493
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is the place to ask, but I've been bitten in multiple different places by the fact that macOS SDK selection differs between aarch64 and x86_64 -- on the former, the fundamental build input is the command-line tools DMG, whereas on the latter, it's a bunch of opensource.apple.com packages. This is responsible for all sorts of cursed inconsistencies in building on both archs. Is the problem to do with waiting for a fresher open-source release from Apple to handle aarch64, or would we accept accepting the binary SDK as an input on both platforms? It's a tricky balance between expediency, consistency, and open-source purity, I suppose.

If there's some initiative to deal with this in particular, I'd love to be pointed to it and help.
