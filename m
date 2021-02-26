From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8.10.x: update cabal-install version to 3.4.0.0
Date: Fri, 26 Feb 2021 11:26:09 +0000
Message-ID: <114344.c786589320@nixpkgs.nixlore.dev>
In-Reply-To: <114344@nixpkgs.nixlore.dev>
References: <114344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114344#issuecomment-786589320
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, at the point when I was involved with that stuff cabal-install was simply not released.

But no I don‘t think that the proposed fix is the right approach here. I think the purpose of the assert here is to make sure, that the Cabal version override does not get applied to a wrong cabal-install version.
