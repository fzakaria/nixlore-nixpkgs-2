From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Disable tests that fail on ZFS with formD normalization
Date: Sat, 17 Sep 2022 00:22:24 +0000
Message-ID: <191423.c1249956318@nixpkgs.nixlore.dev>
In-Reply-To: <191423@nixpkgs.nixlore.dev>
References: <191423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191423#issuecomment-1249956318
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If someone tells me how to collect verbose test logs I can submit them upstream for consideration.

Per [the test suite's Makefile](https://github.com/git/git/blob/d3fa443f97e3a8d75b51341e2d5bac380b7422df/t/Makefile#L12), can you try setting `GIT_TEST_OPTS` to `--verbose --debug`? (And if this works, can you send them here for further context as to why they're failing, so we can make sure they make sense to disable for now?)
