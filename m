From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-format: build using hspec-tasty 1.1.6, hspec-golden 0.1.0.3
Date: Thu, 07 Apr 2022 16:56:24 +0000
Message-ID: <167642.c1091982323@nixpkgs.nixlore.dev>
In-Reply-To: <167642@nixpkgs.nixlore.dev>
References: <167642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167642#issuecomment-1091982323
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann that is indeed complete list. But I also don't expect these to move together with rest of the haskell ecosystem. Most likely they will move together with elm (compiler) releases so they might be a bit annoying to maintain for you during reoccurring work on haskellPackages.

if they get too out of sync we might switch to pulling binaries and doing patchelf.
