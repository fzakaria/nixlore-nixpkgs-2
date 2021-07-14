From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: update stackage and hackage
Date: Wed, 14 Jul 2021 19:33:52 +0000
Message-ID: <129606.c880154742@nixpkgs.nixlore.dev>
In-Reply-To: <129606@nixpkgs.nixlore.dev>
References: <129606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-880154742
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since the agda update also seems to break the agda VM test we need to do something about agda — either by updating / fixing stuff on the agda side or downgrading agda on our side.

I think this is because the standard library has to be updated to 1.7 jointly with the Agda update to 2.6.2. I opened a MR for this here: https://github.com/NixOS/nixpkgs/pull/127639 Maybe I can target that PR towards `haskell-updates`?
