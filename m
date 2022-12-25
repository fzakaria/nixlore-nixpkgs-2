From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc94: 9.4.2 -> 9.4.4
Date: Sun, 25 Dec 2022 22:33:48 +0000
Message-ID: <207710.r1229780486@nixpkgs.nixlore.dev>
In-Reply-To: <207710@nixpkgs.nixlore.dev>
References: <207710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207710#pullrequestreview-1229780486
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

How about also adding ghc944 to pkgs/top-level/release-haskell.nix (and possibly removing ghc943 and ghc942, since there are various packages in aarch64-linux that fail with them)?

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
