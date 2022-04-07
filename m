From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-format: build using hspec-tasty 1.1.6, hspec-golden 0.1.0.3
Date: Thu, 07 Apr 2022 16:52:44 +0000
Message-ID: <167642.c1091979273@nixpkgs.nixlore.dev>
In-Reply-To: <167642@nixpkgs.nixlore.dev>
References: <167642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167642#issuecomment-1091979273
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One issue here is that we only test elmPackages.elm on the haskell-updates branch. None of the other mentioned packages here. So we will not notice if we break any of them.

I want to add them. From what I gathered so far, these are the Haskell based derivations in `elmPackages`:

* `elm`
* `elm-format`
* `elm-instrument`
* `elmi-to-json`

Any others?
