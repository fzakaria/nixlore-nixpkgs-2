From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: fix diskless VMs (round 2)
Date: Tue, 27 Jun 2023 21:48:39 +0000
Message-ID: <233847.c1610265155@nixpkgs.nixlore.dev>
In-Reply-To: <233847@nixpkgs.nixlore.dev>
References: <233847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233847#issuecomment-1610265155
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be closed now after https://github.com/NixOS/nixpkgs/pull/238848 has been merged (which proves that diskless images work). Please also note that https://github.com/NixOS/nixpkgs/issues/240175 is not relevant here because the systemd initrd never worked with a volatile root. I checked that even when the option to run a diskless VM was first introduced in this commit bf41254a8add0d7255505afa3ff8068e0baf4127 it doesn't work with he systemd initrd.
