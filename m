From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: use mktemp instead of TMPDIR
Date: Thu, 05 May 2022 19:44:02 +0000
Message-ID: <171685.c1118981198@nixpkgs.nixlore.dev>
In-Reply-To: <171685@nixpkgs.nixlore.dev>
References: <171685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171685#issuecomment-1118981198
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should then maybe also deliberate cleaning up the temporary directory if `nix-shell` is to be an explicit use case.
