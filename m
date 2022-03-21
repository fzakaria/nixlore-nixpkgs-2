From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: workaround NixOS/nix#6285
Date: Mon, 21 Mar 2022 15:36:25 +0000
Message-ID: <164644.c1074052253@nixpkgs.nixlore.dev>
In-Reply-To: <164644@nixpkgs.nixlore.dev>
References: <164644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164644#issuecomment-1074052253
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does build for me:

```
❯ nix-build -A nixosTests.containers-ip
/nix/store/391vynhri11j8p6fr4736zid3kp6vml4-vm-test-run-containers-ipv4-ipv6
```
