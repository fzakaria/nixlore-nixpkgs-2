From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: update stackage and hackage
Date: Wed, 14 Jul 2021 19:36:23 +0000
Message-ID: <129606.c880156294@nixpkgs.nixlore.dev>
In-Reply-To: <129606@nixpkgs.nixlore.dev>
References: <129606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-880156294
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is because the standard library has to be updated to 1.7 jointly with the Agda update to 2.6.2. I opened a MR for this here: #127639 Maybe I can target that PR towards `haskell-updates`?

Sounds sensible!

> Cedille seems not to be upwards compatible to Agda 2.6.2. I think this should be reported and fixed upstream.

Since we already had a patch for 2.6.1 (which hasn't been merged upstream yet), I fear this may take a while.
