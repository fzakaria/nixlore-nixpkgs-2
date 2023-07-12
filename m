From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 6.4.5 -> 6.5
Date: Wed, 12 Jul 2023 10:56:50 +0000
Message-ID: <242887.c1632288032@nixpkgs.nixlore.dev>
In-Reply-To: <242887@nixpkgs.nixlore.dev>
References: <242887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242887#issuecomment-1632288032
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Pol Dellaiera (2023-07-12 05:38:30)
> @drupol requested changes on this pull request.
> Oh crap, I just validated it too quickly and noticed that tests are not passing anymore.

From the ofborg results, it fails on:
- build dependencies for darwin,
- test dependencies (gnupg) for the passthru.tests on x86_64.linux.

However the test suite passes fine on aarch64-linux,
so I think the mercurial package itself is fine.
