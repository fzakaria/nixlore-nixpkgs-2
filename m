From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: disable static PIE
Date: Sat, 22 May 2021 19:42:42 +0000
Message-ID: <122586.c846454821@nixpkgs.nixlore.dev>
In-Reply-To: <122586@nixpkgs.nixlore.dev>
References: <122586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122586#issuecomment-846454821
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does that work pkgsMusl is very similar to pkgsStatic — except it doesn't link statically.

Correct, static linking is then enable manually. You can see an example here: https://github.com/nh2/static-haskell-nix/blob/master/default.nix

> Also if musl is ever a problem, we have glibc.static by now, something to investigate as well at some point.

Indeed, IIRC musl was chosen for `pkgsStatic` only because glibc was hard to statically link.
