From: "Patagonicus" <Patagonicus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest_xdist breaks tests for bash-completion on armv7l
Date: Sun, 28 Jun 2020 09:28:40 +0000
Message-ID: <91706.c650724296@nixpkgs.nixlore.dev>
In-Reply-To: <91706@nixpkgs.nixlore.dev>
References: <91706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91706#issuecomment-650724296
X-GitHub-Login: Patagonicus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`thefloweringhash` on IRC pointed out to me that the 8 cores of the HC2 are more than many other armv7l machines, so I ran the tests with `-n 2` instead of `-n $NIX_BUILD_CORES`. That also fails, but it looks like it's less tests timing out: http://sprunge.us/ZMC3Mo
