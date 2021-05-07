From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/87] Update haskellPackages including a bump of Hackage and Stackage pin
Date: Fri, 07 May 2021 11:07:08 +0000
Message-ID: <121627.c834273885@nixpkgs.nixlore.dev>
In-Reply-To: <121627@nixpkgs.nixlore.dev>
References: <121627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121627#issuecomment-834273885
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A heads up for anyone interested. There has been the new release of haskell-language-server which is not part of this PR.

So my plan for the next 7 days:

1. Merge this PR soon.
2. Quickly stabilize a next PR with new hls and merge it.
3. Hopefully by that point https://github.com/NixOS/nixpkgs/pull/121839 is merged. Because I would like to do a full let’s try to build all packages and then mark everything remaining broken sweep.
