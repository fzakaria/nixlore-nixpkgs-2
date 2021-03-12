From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.hnix fails to build on macOS
Date: Fri, 12 Mar 2021 19:35:10 +0000
Message-ID: <111562.c797708113@nixpkgs.nixlore.dev>
In-Reply-To: <111562@nixpkgs.nixlore.dev>
References: <111562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111562#issuecomment-797708113
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So.

In that timeframe.

Managed to pull old release from Stackage Nightly. But it is in LTS, which I thing Nixpkgs does not inherit from. And Stackage promises to delete our old project release (and package at all) from next major LTS release.
Pulling-of which was a quest.

So in this timeframe Nixpkgs closures simplified.

Just made a new release with macOS support.
So far *idk* for Nixpkgs build, but made a CI Cabal macOS build and the project passed it.
For `hnix-store-remote` is other story, it uses `linux-headers`.

`hnix-store-core` closures got cleaned-up, sadly without mine participation, so thank you to the people and to `pety`.

So on Hackage update the project would start working.
