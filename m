From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: create binary wrappers
Date: Fri, 21 Aug 2020 22:48:10 +0000
Message-ID: <95569.c678546846@nixpkgs.nixlore.dev>
In-Reply-To: <95569@nixpkgs.nixlore.dev>
References: <95569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95569#issuecomment-678546846
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I'm pretty :-1: on introducing another language into a core part of Nixpkgs like this, especially one that is fairly niche like Nim - presumably this means that it would need to be supported/ported/etc. on new platforms, in addition to what we already support.

If Nim is indeed that much easier to use (haven't tried it personally!), what do you think about instead checking in the generated `.c` files? That way you can continue to use Nim (or whatever) to generate them, but we won't need to depend on it at build time.
