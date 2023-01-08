From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Opencv4 tests and blas provider
Date: Sun, 08 Jan 2023 00:25:16 +0000
Message-ID: <208351.c1374668210@nixpkgs.nixlore.dev>
In-Reply-To: <208351@nixpkgs.nixlore.dev>
References: <208351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208351#issuecomment-1374668210
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oookey, I've refactored out tests into a separate `runCommand` derivation. Main derivation now have two outputs - out and package_tests with binaries and some data for tests. I've also remove qimgv from passthru.tests on darwin since it's not available for this platform (though it's still failing because of clang build timeout). I think now it's ready for review. @Artturin  Can you look again, pls ?
