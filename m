From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koreader: init at 2022.05.1 (built from source)
Date: Fri, 24 Jun 2022 15:18:17 +0000
Message-ID: <178557.c1165676327@nixpkgs.nixlore.dev>
In-Reply-To: <178557@nixpkgs.nixlore.dev>
References: <178557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178557#issuecomment-1165676327
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, **I think that the default `nix-env -iA koreader` should always use the upstream-approved versions of koreader's dependencies.**

Our default should be secure.
I don't see any reason to use a vendored version of e.g. zstd.

Does koreader have tests that we could use to make sure our versions work well?
