From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] coreutils: 8.32 -> 9.0
Date: Mon, 27 Sep 2021 09:30:00 +0000
Message-ID: <139541.c927691820@nixpkgs.nixlore.dev>
In-Reply-To: <139541@nixpkgs.nixlore.dev>
References: <139541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139541#issuecomment-927691820
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Still seems to fail on aarch64-linux while building coreutils in the checkPhase~~
```
FAIL: tests/tail-2/assert
=========================

x
==> a <==
x

==> foo <==
FAIL tests/tail-2/assert.sh (exit status: 1)
```
Test seems flaky on aarch64
