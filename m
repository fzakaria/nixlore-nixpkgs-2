From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "xrootd: provide fuse support (xrootdfs) for Darwin and fix the tests"
Date: Sun, 19 Feb 2023 19:13:09 +0000
Message-ID: <214315.c1436068832@nixpkgs.nixlore.dev>
In-Reply-To: <214315@nixpkgs.nixlore.dev>
References: <214315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214315#issuecomment-1436068832
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found that the `passthru.tests.test-xrdcp` got dropped during the revert and redo.

I'll redo that, since it ensures the functionality of this library and the xrdcp executable, and can be run on all supported platforms. With this test, we could just merge the automatic update from r-ryantm once all the tests are passed.
