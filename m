From: "pbar1" <pbar1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Mon, 21 Nov 2022 00:07:45 +0000
Message-ID: <201798.c1321284969@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1321284969
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've finished `gen-deps` and pushed. This file is run whenever you'd want to update the package version - it fetches the latest GitHub stable release (and calculates its hash), performs `nix-prefetch-url` on the imperative assets in sapling's `setup.py`, and finally renders `deps.nix` which is imported and used in the derivation.
