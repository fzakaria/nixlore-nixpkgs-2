From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Tue, 04 Jul 2023 20:59:54 +0000
Message-ID: <235230.c1620737569@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230#issuecomment-1620737569
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GNU Config patch is now merged!

> The true test of this PR will be when your `gnu-config` patch gets merged and the version bump of `pkgs.gnu-config` causes a test failure (which tells us to update the test!)

Well the issue is making our stuff more lenient in the meantime. I am find having our test be a "living" thing, but wary of making the Nixpkgs version behave "worse" temporarily or permanently.
