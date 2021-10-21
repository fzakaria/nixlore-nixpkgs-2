From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc-vis: Disable library profiling
Date: Thu, 21 Oct 2021 12:20:16 +0000
Message-ID: <142425.c948558849@nixpkgs.nixlore.dev>
In-Reply-To: <142425@nixpkgs.nixlore.dev>
References: <142425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142425#issuecomment-948558849
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there are applications using `ghc-vis` as a library; the interactive use in a nix shell is the main use case and would be served by this, I believe.

But I injecting the path into the source via a patch is indeed even better.
