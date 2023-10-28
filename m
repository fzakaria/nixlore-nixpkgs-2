From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot/kernel: include nvme kmod by default
Date: Sat, 28 Oct 2023 07:00:51 +0000
Message-ID: <254412.c1783727067@nixpkgs.nixlore.dev>
In-Reply-To: <254412@nixpkgs.nixlore.dev>
References: <254412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254412#issuecomment-1783727067
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1:
* Booting over NVMe is popular, and `nvme` is generic.
* Intel's `vmd` wouldn't be appropriate to include, for example, for similar reasons to `pata_marvell`.
* This is common on x86_64, and there are examples in nixos-hardware for aarch64-linux: https://github.com/NixOS/nixos-hardware/blob/80d98a7d55c6e27954a166cb583a41325e9512d7/pine64/rockpro64/default.nix#L5
