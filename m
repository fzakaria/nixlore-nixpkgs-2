From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROOT from nixos-unstable fails to build on aarch64-linux (Nix-on-Droid)
Date: Sun, 09 Aug 2020 13:12:37 +0000
Message-ID: <94993.c671050613@nixpkgs.nixlore.dev>
In-Reply-To: <94993@nixpkgs.nixlore.dev>
References: <94993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94993#issuecomment-671050613
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on whether it fails on hydra, but I can't find any recent unstable aarch64 jobs.

@ShamrockLee, I don't think it makes much sense to compile root on-device anyway, root is giant (pun intended), it times out even on hydra: https://hydra.nixos.org/job/nixos/release-20.03-aarch64/nixpkgs.root.aarch64-linux. The best course of action is probably to install it from a pin that did compile on hydra.
