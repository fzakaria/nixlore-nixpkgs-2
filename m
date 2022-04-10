From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xvfb-run: refactor && add update script
Date: Sun, 10 Apr 2022 20:28:16 +0000
Message-ID: <167233.c1094362801@nixpkgs.nixlore.dev>
In-Reply-To: <167233@nixpkgs.nixlore.dev>
References: <167233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167233#issuecomment-1094362801
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am overwriting xterm to a dummy package because I don't want its icon in my applications and it is enforced when using something with X here https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/xserver.nix#L670 . Now I need to rebuild a bunch of stuff just because the test here uses it. Any ideas how to solve that in a nice way?

Maybe this warrants a new option 

https://github.com/NixOS/nixpkgs/blob/4406aef2240697be4000c40c9d4e8c5cc1763509/lib/lists.nix#L151

https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/nixos/modules/config/system-path.nix#L170

https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=excludepackages
