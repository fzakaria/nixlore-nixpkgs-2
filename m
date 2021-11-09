From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc{901,921,HEAD}: fix aarch64-darwin build
Date: Tue, 09 Nov 2021 19:30:50 +0000
Message-ID: <145128.c964468288@nixpkgs.nixlore.dev>
In-Reply-To: <145128@nixpkgs.nixlore.dev>
References: <145128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145128#issuecomment-964468288
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately ghcHEAD build with ghc921 fails with the following:

I reverted the change and kept only autoSignDarwinBinariesHook change for ghcHEAD, so this PR can be merged.

We can deal with the ghcHEAD issue on aarch64-darwin later when ghc922 is out.
