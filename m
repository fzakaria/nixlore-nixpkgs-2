From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: match binutils targetPrefix definition
Date: Sun, 09 Jul 2023 02:48:58 +0000
Message-ID: <242316.c1627581327@nixpkgs.nixlore.dev>
In-Reply-To: <242316@nixpkgs.nixlore.dev>
References: <242316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242316#issuecomment-1627581327
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ofborg error is strange. I disabled the sandbox, and nixStatic builds for me. That doesn’t seem like it should be necessary when regular nix builds fine, but it was. Even when I had the sandbox enabled, my failure was in `installCheckPhase`.
