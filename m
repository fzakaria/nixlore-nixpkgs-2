From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psmisc: 23.5 -> 23.6
Date: Tue, 15 Aug 2023 09:58:41 +0000
Message-ID: <248592.c1678685848@nixpkgs.nixlore.dev>
In-Reply-To: <248592@nixpkgs.nixlore.dev>
References: <248592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248592#issuecomment-1678685848
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is the actual test: https://github.com/nhorman/rng-tools/blob/master/tests/rngtestjitter.sh#L15

It does disable most of hardware-accelerating bits and uses AES directly. The test timeout is 30s. You can try to run that command directly and see how it behaves from run to run on your system.
