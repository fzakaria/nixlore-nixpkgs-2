From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ccache` from `pkgs.pkgsCross.gnu32` fails tests on a x86-64 host
Date: Fri, 10 Dec 2021 01:09:50 +0000
Message-ID: <149880.c990475808@nixpkgs.nixlore.dev>
In-Reply-To: <149880@nixpkgs.nixlore.dev>
References: <149880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149880#issuecomment-990475808
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'm surprised the tests are running at all in a cross-compilation scenario. Maybe you are already on a 32-bit build machine, but forcing the cross-compilation pathway with pkgsCross?

Also, unrelated to this specific issue, if you are trying to build 32-bit binaries on an x86 host you may have better luck with `pkgsi686Linux`, which tends to be more reliable as it builds natively.
