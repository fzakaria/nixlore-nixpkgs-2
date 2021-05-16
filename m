From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] haskell: update package set
Date: Sun, 16 May 2021 05:46:26 +0000
Message-ID: <122719.c841772286@nixpkgs.nixlore.dev>
In-Reply-To: <122719@nixpkgs.nixlore.dev>
References: <122719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122719#issuecomment-841772286
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn I looked into HLS on GHC-9.0 a little.

From https://github.com/haskell/haskell-language-server/issues/297, it appears HLS currently doesn't work on GHC-9.0.  I disabled the tests on Hydra in 0c7f757.

Although if this wasn't the right thing to do, let me know and we can revert this.

Alternatively, I was wondering if marking HLS as `markBroken` in `configuration-ghc-9.0.x.nix` would be a better solution.
