From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zbar: 0.23.90 -> 0.23.92 (+ enable checkPhase)
Date: Fri, 21 Apr 2023 19:53:53 +0000
Message-ID: <226968.c1518271925@nixpkgs.nixlore.dev>
In-Reply-To: <226968@nixpkgs.nixlore.dev>
References: <226968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226968#issuecomment-1518271925
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests will work if in the darwin case you add `argp-standalone` to `nativeCheckInputs` and add a `preCheck` with `export NIX_LDFLAGS="$NIX_LDFLAGS -largp"`.
