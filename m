From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.scipy: Set HOME to a writeable directory
Date: Sun, 30 Jul 2023 14:50:58 +0000
Message-ID: <246152.c1657192877@nixpkgs.nixlore.dev>
In-Reply-To: <246152@nixpkgs.nixlore.dev>
References: <246152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246152#issuecomment-1657192877
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why you think the first commit is required.

Because of [this build log](https://hydra.nixos.org/log/7bip658158274pr1flx7aq24q9m8hr76-python3.10-scipy-1.11.1.drv) (already linked in https://github.com/NixOS/nixpkgs/pull/239969#issuecomment-1657132110) from [this build](https://hydra.nixos.org/build/229863854), from [this evaluation](https://hydra.nixos.org/eval/1797964?filter=scipy&compare=1797817&full=#tabs-now-fail).
