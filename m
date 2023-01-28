From: "prsteele" <prsteele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: mark some broken packages as not broken
Date: Sat, 28 Jan 2023 18:04:28 +0000
Message-ID: <211517.c1407453636@nixpkgs.nixlore.dev>
In-Reply-To: <211517@nixpkgs.nixlore.dev>
References: <211517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211517#issuecomment-1407453636
X-GitHub-Login: prsteele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I can reproduce the failure you observed. It looks like `hspec` got a new version, and `glpk-headers` depends on versions that aren't included any more.

I'll get a `0.5.1` version out for these packages that works with the current `haskell-updates` branch.
