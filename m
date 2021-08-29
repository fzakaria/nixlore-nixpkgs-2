From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] haskellPackages: update stackage and hackage
Date: Sun, 29 Aug 2021 12:44:03 +0000
Message-ID: <135453.c907785599@nixpkgs.nixlore.dev>
In-Reply-To: <135453@nixpkgs.nixlore.dev>
References: <135453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135453#issuecomment-907785599
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll need to replace `ghc8105Binary` by `ghc8107Binary` most likely to solve the issues on `x86_64-darwin`. That's not super urgent however as it's used on `aarch64-darwin` exclusively atm.

Will need some investigation if GHC 9.2.1 just suffers from the same bug or we'll need to change something in its build.
