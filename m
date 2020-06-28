From: "Patagonicus" <Patagonicus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest_xdist breaks tests for bash-completion on armv7l
Date: Sun, 28 Jun 2020 09:53:29 +0000
Message-ID: <91706.c650727042@nixpkgs.nixlore.dev>
In-Reply-To: <91706@nixpkgs.nixlore.dev>
References: <91706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91706#issuecomment-650727042
X-GitHub-Login: Patagonicus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did another run. It's not deterministic. The second try with `-n 2` passed.

The original commit already mentions that the tests are flaky. I'm not sure that tests failing gives any meaningful data, at least when the tests are run in parallel.
