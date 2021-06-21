From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] haskellPackages: update stackage and hackage
Date: Mon, 21 Jun 2021 14:34:23 +0000
Message-ID: <127438.c865083186@nixpkgs.nixlore.dev>
In-Reply-To: <127438@nixpkgs.nixlore.dev>
References: <127438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127438#issuecomment-865083186
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `tmp-postgres`' test suite is flaky or fails on hydra in a way it doesn't locally. `rel8` fails on `aarch64-linux`, not sure if general issue or platform specific. I would love for this stuff to work when we merge (since rel8 is the exciting new thing).
