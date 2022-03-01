From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add cardano-wallet
Date: Tue, 01 Mar 2022 03:15:11 +0000
Message-ID: <161723.c1054955150@nixpkgs.nixlore.dev>
In-Reply-To: <161723@nixpkgs.nixlore.dev>
References: <161723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161723#issuecomment-1054955150
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @leifhelm - as you see, many of our cardano-wallet Haskell package dependencies aren't even on Hackage, let alone in a Stackage LTS. Thankfully, nix flakes make out-of-tree project builds much easier for users.
