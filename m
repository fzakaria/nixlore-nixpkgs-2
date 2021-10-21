From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc-vis: Disable library profiling
Date: Thu, 21 Oct 2021 08:14:10 +0000
Message-ID: <142425.c948368768@nixpkgs.nixlore.dev>
In-Reply-To: <142425@nixpkgs.nixlore.dev>
References: <142425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142425#issuecomment-948368768
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s good to hear!

`ghc-vis` is a library, but typically used in GHCi, so adding `graphviz` to the `propagatedBuildInputs` should work at least in most cases, shouldn’t it?
