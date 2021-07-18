From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] haskellPackages: update stackage and hackage
Date: Sun, 18 Jul 2021 01:24:01 +0000
Message-ID: <130424.c881982582@nixpkgs.nixlore.dev>
In-Reply-To: <130424@nixpkgs.nixlore.dev>
References: <130424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130424#issuecomment-881982582
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `hnix` is broken, which is causing a bunch of its reverse dependencies to fail: https://hydra.nixos.org/build/147858081

If someone were to fix this, I imagine it would end up fixing a bunch of the reverse dependencies as well.
