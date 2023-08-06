From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.quantulum3: fix build by adding setuptools
Date: Sun, 06 Aug 2023 08:13:27 +0000
Message-ID: <247470.c1666768651@nixpkgs.nixlore.dev>
In-Reply-To: <247470@nixpkgs.nixlore.dev>
References: <247470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247470#issuecomment-1666768651
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> very weird, I tested this and it was working. Thanks for fixing it!

It got broke only on `staging-next`, due to numerous updates to python core packages. See https://github.com/NixOS/nixpkgs/pull/245935 and e.g this evaluation: https://hydra.nixos.org/eval/1798274?compare=1798270#tabs-now-fail
