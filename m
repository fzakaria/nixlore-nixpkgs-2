From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GHC loadArchive clang++ error on macOS
Date: Thu, 01 Dec 2022 19:15:39 +0000
Message-ID: <149942.c1334232296@nixpkgs.nixlore.dev>
In-Reply-To: <149942@nixpkgs.nixlore.dev>
References: <149942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149942#issuecomment-1334232296
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As stated above, the workaround is not satisfactory, as it may break legitimate use cases that are already working today.

Building cabal-install on darwin is unaffected by this issue:

* https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/cabal-install.aarch64-darwin
* https://hydra.nixos.org/job/nixpkgs/trunk/cabal-install.x86_64-darwin
