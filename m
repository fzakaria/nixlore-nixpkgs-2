From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: Wrap an unwrapped derivation
Date: Tue, 15 Dec 2020 18:13:08 +0000
Message-ID: <106959.c745470305@nixpkgs.nixlore.dev>
In-Reply-To: <106959@nixpkgs.nixlore.dev>
References: <106959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106959#issuecomment-745470305
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main concern with wrapping in this way is that it makes it much harder to override the Rust "unwrapped" derivation.

Would it be more helpful to use "--suffix" instead of "--prefix" so the user can use their own Nix version?
