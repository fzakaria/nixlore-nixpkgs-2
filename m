From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: shallow clone for submodules
Date: Mon, 11 Sep 2023 05:41:15 +0000
Message-ID: <254172.r1619157906@nixpkgs.nixlore.dev>
In-Reply-To: <254172@nixpkgs.nixlore.dev>
References: <254172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254172#pullrequestreview-1619157906
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you add a few tests to `fetchgit/tests.nix` (runnable with `nix build -f . "tests.fetchgit"`), with hashes from before this change.
