From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc 8.x: fix cross compilation to windows
Date: Thu, 09 Sep 2021 15:07:53 +0000
Message-ID: <132199.c916187020@nixpkgs.nixlore.dev>
In-Reply-To: <132199@nixpkgs.nixlore.dev>
References: <132199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132199#issuecomment-916187020
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ghc 9.x derivations hit https://gitlab.haskell.org/ghc/ghc/-/issues/18143 early in the build, so I'm not sure whether any of the changes here are needed there, or if they just make things worse, so I'm changing the scope of this PR to be 8.x only
