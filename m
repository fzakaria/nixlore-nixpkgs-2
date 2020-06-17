From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cachix: Remove profiling override on GHC >=8.8
Date: Wed, 17 Jun 2020 18:38:16 +0000
Message-ID: <90684.c645550082@nixpkgs.nixlore.dev>
In-Reply-To: <90684@nixpkgs.nixlore.dev>
References: <90684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90684#issuecomment-645550082
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This line needs to have `-optcxx` for it to work in the new way, or so it seems

https://github.com/cachix/cachix/blob/master/cachix/cachix.cabal#L121
