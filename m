From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] haskellPackages: update stackage and hackage
Date: Fri, 24 Sep 2021 09:36:39 +0000
Message-ID: <138596.c926489049@nixpkgs.nixlore.dev>
In-Reply-To: <138596@nixpkgs.nixlore.dev>
References: <138596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138596#issuecomment-926489049
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it safe to pin `haskell-updates`, or will it be force-pushed to?

I would be careful with that because of cache misses. But yeah, haskell-updates is force-push protected.
