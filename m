From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.boot.biosUsb.x86_64-linux fails on hydra: "cpage out of range (5)"
Date: Sun, 08 May 2022 10:06:49 +0000
Message-ID: <170803.c1120388797@nixpkgs.nixlore.dev>
In-Reply-To: <170803@nixpkgs.nixlore.dev>
References: <170803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170803#issuecomment-1120388797
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's bone-chilling, but on a more practical note: should we just patch `kvmclock_init` out of seabios in nixpkgs? Is using the TSC timer supposed to make a difference? I haven't noticed a speed-up, certainly not on a factor of 1000.
