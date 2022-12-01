From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix infinite timeout
Date: Thu, 01 Dec 2022 15:38:03 +0000
Message-ID: <201202.c1333953114@nixpkgs.nixlore.dev>
In-Reply-To: <201202@nixpkgs.nixlore.dev>
References: <201202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201202#issuecomment-1333953114
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we can have a NixOS test for infinite timeouts on the same model as GRUB, @m-bdf ?

I can't find a test for GRUB's timeout… The option is set there to avoid automatic entry selection, but it is not tested: https://github.com/NixOS/nixpkgs/blob/9f6a1541c74b9b1f6a0700f638b5287f2f27771b/nixos/tests/grub.nix#L11
