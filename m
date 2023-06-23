From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: use cfg.host.pkgs
Date: Fri, 23 Jun 2023 17:33:37 +0000
Message-ID: <238596.c1604605582@nixpkgs.nixlore.dev>
In-Reply-To: <238596@nixpkgs.nixlore.dev>
References: <238596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238596#issuecomment-1604605582
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed locally that this PR fixes `darwin.builder` on `aarch64-darwin`.  Specifically, I first tested that `darwin.builder` failed locally on `master` for the reason described in https://github.com/NixOS/nixpkgs/pull/236656#issuecomment-1596913212 and then worked when I switched to this branch.

*HOWEVER*, I had to also wipe the old `nixos.qcow2` image before it worked again.
