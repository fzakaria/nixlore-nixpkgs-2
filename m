From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-dev (88.0.4300.0): ozone/wayland does not work
Date: Sat, 07 Nov 2020 10:07:34 +0000
Message-ID: <103049.c723426493@nixpkgs.nixlore.dev>
In-Reply-To: <103049@nixpkgs.nixlore.dev>
References: <103049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103049#issuecomment-723426493
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had it working once: https://github.com/NixOS/nixpkgs/pull/97201#issuecomment-709548352 (didn't re-test lately tho)

It might also be a hardware/driver thing (changing `--user-data-dir=` might also help if it's related to any local state).
Do you get any additional output (I usually get way more output)?
Or it might be due to one of the many upstream bugs (https://bugs.chromium.org/p/chromium/issues/detail?id=578890).

But if this is indeed related to Nix investigating/fixing it would be very nice.
