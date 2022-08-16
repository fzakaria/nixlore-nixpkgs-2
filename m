From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spice-webdavd: init
Date: Tue, 16 Aug 2022 18:34:43 +0000
Message-ID: <186536.c1217004506@nixpkgs.nixlore.dev>
In-Reply-To: <186536@nixpkgs.nixlore.dev>
References: <186536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186536#issuecomment-1217004506
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to reproduce this on my `x86_64-linux` system, everything works fine for me.

Which nixpkgs did you apply my patch on top of? When I build `virt-viewer` and the VM you've supplied with the commit I propose in this PR (9c52987b51dc3af5dade4dcaa04a3b0ff0bd1d0a) I get `/nix/store/3mxwz64a93m16vgbm8hk4kg60hxnlrnp-virt-viewer-11.0/` and `/nix/store/f20yd1p1cr0nnwcmf5ighqf0zyq5dj5g-nixos-vm/` as my store paths. I'm using whatever `nixos-generate` `nix run` gives me.
