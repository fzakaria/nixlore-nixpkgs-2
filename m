From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak ghcide
Date: Tue, 15 Dec 2020 15:51:01 +0000
Message-ID: <106897.c745380811@nixpkgs.nixlore.dev>
In-Reply-To: <106897@nixpkgs.nixlore.dev>
References: <106897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106897#issuecomment-745380811
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the best we can do is an `unmarkBroken` + `doDistribute`. The only other option I see would be an override in `cabal2nix` and I don‘t like those.

We have precedent for this with other packages in `configuration-common.nix`.
