From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: set default to 0.16
Date: Sat, 29 Jul 2023 19:27:42 +0000
Message-ID: <245704.c1656849532@nixpkgs.nixlore.dev>
In-Reply-To: <245704@nixpkgs.nixlore.dev>
References: <245704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245704#issuecomment-1656849532
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Click at the grey square messages from OfBorg.

Oh, I missed that - looks like I've become too used to CI timeouts... :o
It looks like `nixosTests.tinywl` already broke recently: https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.tinywl.x86_64-linux/all (e.g., https://hydra.nixos.org/build/229616679)
So this is unrelated to this PR (apart from the possibility of additional regressions due to the wlroots bump but we should test `tinywl` with the most recent wlroots version anyway).
