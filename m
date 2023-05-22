From: "twesterhout" <twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable tests for Halide; replace llvmPackages.stdenv with stdenv
Date: Mon, 22 May 2023 18:56:53 +0000
Message-ID: <224473.c1557740532@nixpkgs.nixlore.dev>
In-Reply-To: <224473@nixpkgs.nixlore.dev>
References: <224473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224473#issuecomment-1557740532
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking!

> On my system the test 520 performance_memcpy failed.

Is this something that you can reproduce from run to run? And is that under a heavy system load?

As far as I know, Halide compares their simple memory copy implementation to the system one and asserts that it takes no longer than `3 * time(memcpy)`.
