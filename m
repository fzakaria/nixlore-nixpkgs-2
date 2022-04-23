From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.6.6 -> 2.7.1
Date: Sat, 23 Apr 2022 14:40:26 +0000
Message-ID: <166010.c1107513901@nixpkgs.nixlore.dev>
In-Reply-To: <166010@nixpkgs.nixlore.dev>
References: <166010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166010#issuecomment-1107513901
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The integration test works on my machine :thinking: 

Tested on fb0a5839170561f4d752ed96fb4856f2d3a10c5d with 

```
$ nix-build . -A nixosTests.mytest.driverInteractive
$ ./result/bin/nixos-test-driver --interactive
```
