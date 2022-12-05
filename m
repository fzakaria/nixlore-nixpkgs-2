From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emanote: patch out erroneous runtime deps due to cabal _Path module
Date: Mon, 05 Dec 2022 20:01:02 +0000
Message-ID: <204675.c1338090334@nixpkgs.nixlore.dev>
In-Reply-To: <204675@nixpkgs.nixlore.dev>
References: <204675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204675#issuecomment-1338090334
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that emanote still has a runtime dependency on nodejs via tailwindcss, which accounts for most of the remaining size.

Tangential, but I really want to rewrite the Tailwind compiler in Haskell. It would also help https://github.com/EmaApps/ema/issues/20 in addition to https://github.com/EmaApps/emanote/issues/384#issuecomment-1325435702
