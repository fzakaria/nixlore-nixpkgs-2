From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: workaround NixOS/nix#6285
Date: Tue, 22 Mar 2022 09:41:09 +0000
Message-ID: <164644.c1074941157@nixpkgs.nixlore.dev>
In-Reply-To: <164644@nixpkgs.nixlore.dev>
References: <164644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164644#issuecomment-1074941157
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I checked out staging with this fix (6facca010bdbceada530ed1050db574c9bd6ef12) and successfully built `nixosTests.containers-ip` overnight:

```
❯ nix-build -A nixosTests.containers-ip
/nix/store/r7y65rkmdaz0p1j1lgbi4bq2m5phd8y5-vm-test-run-containers-ipv4-ipv6
````
