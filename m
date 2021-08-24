From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] haskellPackages: update stackage and hackage
Date: Tue, 24 Aug 2021 08:37:34 +0000
Message-ID: <135453.c904442224@nixpkgs.nixlore.dev>
In-Reply-To: <135453@nixpkgs.nixlore.dev>
References: <135453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135453#issuecomment-904442224
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My guess is that it's [NixOS/nix#3605](https://github.com/NixOS/nix/issues/3605) which is darwin-only and it didn't get reported because it's not the kind of error that is expected. Speculation though.

Pretty sure this also happens on non-darwin that the store path is fully realized on the builder, but somehow fails to transfer, so the build fails, but the log doesn't show what happened.

In the tomland case: I restarted it yesterday (has a flaky test suite), but forgot to restart its reverse dependencies.
