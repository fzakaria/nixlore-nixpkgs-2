From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage cannot cross-compile anymore
Date: Thu, 09 Dec 2021 20:19:16 +0000
Message-ID: <149593.c990214645@nixpkgs.nixlore.dev>
In-Reply-To: <149593@nixpkgs.nixlore.dev>
References: <149593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149593#issuecomment-990214645
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh just looking at the docs now looks like I've misunderstood what `hostPlatform` is all along. I think what I meant was `buildPlatform`.

Anyway, looks like it doesn't disable it by default: https://nixos.org/manual/nixpkgs/stable/#cross-testsuite-runs-host-code

Which surprises me because I would have expected most packages' `checkPhase`s would need to run host-native code. But it should be a simple fix..
