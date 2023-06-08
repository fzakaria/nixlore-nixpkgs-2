From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixosTests: fix tests that relies on an empty rootfs using a bootloader
Date: Thu, 08 Jun 2023 15:01:13 +0000
Message-ID: <234030.c1582756842@nixpkgs.nixlore.dev>
In-Reply-To: <234030@nixpkgs.nixlore.dev>
References: <234030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234030#issuecomment-1582756842
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These tests also need this fix:
> 
> * `nixos/tests/luks.nix`
> * `nixos/tests/lvm2/systemd-stage-1.nix`

lvm2-sd1 is already working. Thinpool is broken for unrelated reasons but maintainers didn't get back to me, cc @ajs124.

LUKS is fixed now, this is ready.
