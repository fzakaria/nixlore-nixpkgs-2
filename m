From: "moyamo" <moyamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord requires upgrade to 0.0.12
Date: Sat, 12 Sep 2020 08:49:08 +0000
Message-ID: <97828.c691448106@nixpkgs.nixlore.dev>
In-Reply-To: <97828@nixpkgs.nixlore.dev>
References: <97828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97828#issuecomment-691448106
X-GitHub-Login: moyamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it's in the pipeline already https://github.com/NixOS/nixpkgs/pull/97708. I think it will only be available in the channels once the Hydra tests pass.

To get Discord 0.12 right now you can run

``` bash
nix-env -f https://github.com/NixOS/nixpkgs/archive/release-20.03.tar.gz -iA discord
```
