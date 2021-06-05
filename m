From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Sat, 05 Jun 2021 04:55:43 +0000
Message-ID: <125600.c855183641@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#issuecomment-855183641
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why the `fileSystems` option isn't working. It doesn't even appear to be set.
```
env NIX_PATH='nixpkgs=/home/matt/src/nixpkgs:nixos-config=/home/matt/src/nixpkgs/anbox-test/anbox.nix' nixos-option fileSystems | grep binder
```
nothing.
