From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyg-lib: init at 0.4.0-unstable-2024-04-29
Date: Sun, 28 Apr 2024 00:49:24 +0000
Message-ID: <252573.c2081268784@nixpkgs.nixlore.dev>
In-Reply-To: <252573@nixpkgs.nixlore.dev>
References: <252573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252573#issuecomment-2081268784
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium `pyg-lib` 0.2.0 does not build on current `nixos-unstable`, because its `torch` is too new.

You would have to update to `0.4.0` or so, but that doesn't trivially build yet due to vendored dependencies (e.g. METIS).
Could you have a look at rebasing that?

I have extracted your `parallel-hashmap` commit into PR #307346,
