From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Thu, 04 Mar 2021 22:55:02 +0000
Message-ID: <115016.c791006965@nixpkgs.nixlore.dev>
In-Reply-To: <115016@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#issuecomment-791006965
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > building of '/nix/store/a8hlrwq6vy08asviqib3wh78lzpmiryn-homeassistant-2021.3.0.drv!out' from .drv file timed out after 3600 seconds
> 
> The aarch64 ofborg builder seems to timeout near the end of the tests. I have a raspberrypi4 here, but could someone else give the nixos test on aarch64 a try, too?

There is a problem I can reproduce on aarch64, where a test times out, maybe multiple.

> tests/components/zha/test_discover.py::test_group_probe_cleanup_called[pyloop]
