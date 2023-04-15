From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnuradioPackages.osmosdr: enable for gnuradio 3.10
Date: Sat, 15 Apr 2023 16:59:04 +0000
Message-ID: <226300.c1509892953@nixpkgs.nixlore.dev>
In-Reply-To: <226300@nixpkgs.nixlore.dev>
References: <226300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226300#issuecomment-1509892953
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a test for this PR, we should strive to make `gqrx` compile with GR3.10. I pushed a minimal change doing that, but `gqrx` won't compile. This needs more work...

Just asking, why log4cpp/spdlog needs to be added to everything that uses gnuradio? It seems to be a core component, isn't possible to propagate it from the gnuradio package?
