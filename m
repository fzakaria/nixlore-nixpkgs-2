From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: add networking.interfaces.<name>.ipv[46].routes.type
Date: Thu, 02 Jun 2022 18:22:47 +0000
Message-ID: <175743.c1145176721@nixpkgs.nixlore.dev>
In-Reply-To: <175743@nixpkgs.nixlore.dev>
References: <175743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175743#issuecomment-1145176721
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running the tests with these commands, which I thought is what ofborg uses, but I might be wrong:

```
nix-build -A nixosTests.networking.scripted
nix-build -A nixosTests.networking.networkd
```
