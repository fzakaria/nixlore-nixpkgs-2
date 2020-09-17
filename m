From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dmidecode: added recommended patches
Date: Thu, 17 Sep 2020 18:30:27 +0000
Message-ID: <97614.c694419470@nixpkgs.nixlore.dev>
In-Reply-To: <97614@nixpkgs.nixlore.dev>
References: <97614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97614#issuecomment-694419470
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was using nix-env to quickly test because on executing `dmidecode` it would crash. So I would install only locally and in case of crash I'd hard reset hardware. If I were using nixos-rebuild to test, it would crash the host and I'd have to manually do a recover, remove disk, etc. So yes, I was using `nix-env` for this.

Edit: I was using `unstable` channel which wasn't updated yet. This might be the problem then. What I was trying to test is the NixOS mainstream version not having the bug. (Not my fork that worked.) Guess I'll have to wait more then so builds can catch up?
