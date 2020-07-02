From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest_xdist breaks tests for bash-completion on armv7l
Date: Thu, 02 Jul 2020 00:52:09 +0000
Message-ID: <91706.c652716751@nixpkgs.nixlore.dev>
In-Reply-To: <91706@nixpkgs.nixlore.dev>
References: <91706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91706#issuecomment-652716751
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this as well on the same hardware. I wrote a patch to increase the timeout, but it still fails even if I increase it to 500 seconds if my machine is running other builds. The tests that fail seem pretty much random. If my machine has no load, it succeeds even with the original (30 second) timeout.
