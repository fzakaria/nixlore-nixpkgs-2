From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: init at 3.0.2
Date: Wed, 11 Oct 2023 16:40:56 +0000
Message-ID: <214563.c1758086477@nixpkgs.nixlore.dev>
In-Reply-To: <214563@nixpkgs.nixlore.dev>
References: <214563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214563#issuecomment-1758086477
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I have opened this PR several updates to Flaresolverr have made the packaging even more hacky. In particular, `flaresolverr` now tries to apply a patch to the `chromedriver` binary. Parallely, cloudfare verifications have evolved and I don't have a usecase for that anymore. As a consequence I'm closing this PR. 
If anyone is ever interested in taking over that work, a good starting point would be here: https://github.com/JulienMalka/nix-config/tree/cdb8856b3e475b533939045f62b5adf89138e136/packages/flaresolverr
