From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghcHEAD.inline-c-cpp: drop obsolete override
Date: Tue, 08 Aug 2023 12:41:32 +0000
Message-ID: <247824.r1567203415@nixpkgs.nixlore.dev>
In-Reply-To: <247824@nixpkgs.nixlore.dev>
References: <247824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247824#pullrequestreview-1567203415
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This flag is the default behavior since 9.4, so it shouldn't be set in 9.4 and above, even if it is harmless.

By leaving these definitions in the ghc <9.4 files, they can die off with those releases eventually, which I think is preferable over keeping this around indefinitely.
