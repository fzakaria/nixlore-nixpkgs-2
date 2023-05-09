From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.aiohttp` build failure on x86_64-linux as of `852f4bea`
Date: Tue, 09 May 2023 13:34:48 +0000
Message-ID: <230597.c1540137853@nixpkgs.nixlore.dev>
In-Reply-To: <230597@nixpkgs.nixlore.dev>
References: <230597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230597#issuecomment-1540137853
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this too, but I think the tests might just be flaky when running with multiple other Nix builds. I eventually got it working by just letting it build it by itself.

I'm guessing the flakyness might be a regression from https://github.com/NixOS/nixpkgs/pull/223295?

It's building on master right now: https://hydra.nixos.org/job/nixpkgs/trunk/python39Packages.aiohttp.x86_64-linux/all.
