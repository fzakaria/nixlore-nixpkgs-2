From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platforms.nix: use {} on failed detection instead of silently assuming pc
Date: Sun, 06 Mar 2022 21:13:50 +0000
Message-ID: <161156.c1060040343@nixpkgs.nixlore.dev>
In-Reply-To: <161156@nixpkgs.nixlore.dev>
References: <161156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161156#issuecomment-1060040343
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually on second thought we could also return an `{}`. This whole module is kind of legacy, but the idea is then one would end up with bank `gcc`, `linux-kernel`, and `rustc` configs, which seems mostly safe?

Really, the `linux-kernel ` stuff shouldn't be here at all, except for the extent to which the "Kernel headers" derivation relies on it.
