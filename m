From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] Haskell updates
Date: Tue, 25 May 2021 10:42:19 +0000
Message-ID: <123682.c847759891@nixpkgs.nixlore.dev>
In-Reply-To: <123682@nixpkgs.nixlore.dev>
References: <123682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123682#issuecomment-847759891
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hoogle` on ghc901 has not ever worked. peti used those jobs as a kind of canary when the ghc could be consider ready.

`reflex` is a cached false positive which you can tell by the fact that `reflex-dom` is building.
