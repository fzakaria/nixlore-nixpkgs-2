From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.pytest-xdist is non-deterministic
Date: Sun, 26 Sep 2021 23:11:44 +0000
Message-ID: <139292.c927389070@nixpkgs.nixlore.dev>
In-Reply-To: <139292@nixpkgs.nixlore.dev>
References: <139292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139292#issuecomment-927389070
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might want to check out #22570

Oh, nice! It has some hints about manual bytecode generation. I'll take a closer look.

Meanwhile filed request against `diffoscope` to get better default rendering of `.pyc` diffs: https://salsa.debian.org/reproducible-builds/diffoscope/-/issues/278
