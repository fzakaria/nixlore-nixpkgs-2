From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Fri, 10 Jun 2022 12:22:47 +0000
Message-ID: <176661.c1152302287@nixpkgs.nixlore.dev>
In-Reply-To: <176661@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1152302287
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One sensible test that someone on aarch64-darwin should run is whether this has any effect on bootstrapping stdenv.

What would be the best way to do that? When I try to build `stdenv` on aarch64-darwin after applying the change, nix still gets it from the cache.

I’m running `nix store gc` right now to clear things out, so I can disable substituters (`--option substituters ''` and have it rebuild as much as possible, but that’s going to take some time.
