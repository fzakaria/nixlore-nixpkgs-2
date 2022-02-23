From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Write tests for nixos-install.
Date: Wed, 23 Feb 2022 15:19:41 +0000
Message-ID: <159773.c1048893975@nixpkgs.nixlore.dev>
In-Reply-To: <159773@nixpkgs.nixlore.dev>
References: <159773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159773#issuecomment-1048893975
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have tests for NixOS installation, in `nixos/tests/installer.nix`.
All except `grub1` (legacy?) currently pass on [hydra](https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-jobs) (search `nixos.tests.installer`)
You can't write a test without resolving your issue, and you shouldn't resolve your issue without a test, so I don't see the purpose of this issue.

I also want more and better tests, but I don't think this issue is going to help with that.

Closing as duplicate of #156212
