From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hackagePackages: dontCheck cryptohash-sha512, dontCheck hnix-store-remote
Date: Sat, 02 Jan 2021 03:07:04 +0000
Message-ID: <108010.c753422973@nixpkgs.nixlore.dev>
In-Reply-To: <108010@nixpkgs.nixlore.dev>
References: <108010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108010#issuecomment-753422973
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Anton-Latukha Hey, sorry, I don't quite understand what needs to be done here.

Could you summarize what needs to happen for `hnix-store-remote` in order to get it building here in nixpkgs?  It looks like `hnist-store-remote-0.4` needs `hnix-store-core-0.4`, but `hnix-store-core` is locked to version 0.2 in Stackage nightly: https://github.com/commercialhaskell/stackage/issues/5766

I'd suggest trying to fix https://github.com/commercialhaskell/stackage/issues/5766 before trying to get `hnix-store-remote` working here in nixpkgs.
