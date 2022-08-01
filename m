From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polaris-web: build-50 -> build-54
Date: Mon, 01 Aug 2022 16:18:12 +0000
Message-ID: <180823.c1201417903@nixpkgs.nixlore.dev>
In-Reply-To: <180823@nixpkgs.nixlore.dev>
References: <180823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180823#issuecomment-1201417903
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pbsds Is -7000 lines in the diff really correct? It seems like a lot to lose.

Sorry for the late reply. Upstream i believe swapped a dependency, which in turn has lots of subdependencies. It's a node project after all.
