From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: use lib.systems.equals for crossSystem
Date: Wed, 13 Sep 2023 05:02:34 +0000
Message-ID: <254763.c1716948502@nixpkgs.nixlore.dev>
In-Reply-To: <254763@nixpkgs.nixlore.dev>
References: <254763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254763#issuecomment-1716948502
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be too pendantic, but I wonder if tests that instantiate all of Nixpkgs are more meta and therefore should be imported into `pkgs/top-level/release.nix` (perhaps not directly) rather than Nixpkgs itself.

(Basically the same issue I have with `pkgsCross` and friends.)
