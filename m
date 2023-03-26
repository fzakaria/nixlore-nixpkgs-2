From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdp-tools: 1.2.9 -> 1.3.1
Date: Sun, 26 Mar 2023 16:41:02 +0000
Message-ID: <222033.c1484153242@nixpkgs.nixlore.dev>
In-Reply-To: <222033@nixpkgs.nixlore.dev>
References: <222033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222033#issuecomment-1484153242
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sincere Apologies on my part.

So `nix-prefetch-url "https://github.com/xdp-project/xdp-tools/commit/a7df567634af77381832a2212c5f5099b07734f3.patch"` results in a different hash because `fetchpatch` changes the downloaded diff itself?

Is there any way to get the hash before attempting to build the derivation?
