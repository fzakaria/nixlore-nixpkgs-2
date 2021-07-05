From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with tarball channel
Date: Mon, 05 Jul 2021 17:53:03 +0000
Message-ID: <129331.c874259453@nixpkgs.nixlore.dev>
In-Reply-To: <129331@nixpkgs.nixlore.dev>
References: <129331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129331#issuecomment-874259453
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must add that I'm trying to repro this on a fresh VM and it's working fine... so weird.

Any ideas what could be going on? How could nix-build not download the nixexprs because they are in /mnt/nix/store but then fail because it's not in /nix/store?
