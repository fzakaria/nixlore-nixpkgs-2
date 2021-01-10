From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ can't boot with latest kernel 5.7.19
Date: Sun, 10 Jan 2021 19:05:13 +0000
Message-ID: <97064.c757526742@nixpkgs.nixlore.dev>
In-Reply-To: <97064@nixpkgs.nixlore.dev>
References: <97064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97064#issuecomment-757526742
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @petabyteboy Do you plan to process your findings in a way they emerge out of this thread toward some sort of greater audience (upstreaming, PR to nixpkgs, etc.)?

- I'm not sure if patching the u-boot source code is the best way to fix this, I would think these values should be configurable somehow, but I don't know how
- we'll have to keep increasing it as kernels get bigger and bigger
- existing installations will still break when updating to newer, larger kernels as there is no boot loader installation script to update u-boot to a new version

So the patch I posted was more of a temporary solution, but it could still be helpful for many people to package it in nixpkgs until a better way is known.
