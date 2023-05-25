From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.mountHostNixStore` option
Date: Thu, 25 May 2023 16:30:39 +0000
Message-ID: <227881.c1563193139@nixpkgs.nixlore.dev>
In-Reply-To: <227881@nixpkgs.nixlore.dev>
References: <227881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227881#issuecomment-1563193139
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is misleading test, what should be tested is booting a NixOS system in a LUKS rootfs, not a frankenstein of NixOS system in host Nix store and empty LUKS rootfs via specialization.

Isn't this what the installer tests are for? Testing LUKS doesn't necessarily mean testing the store being on the root fs, and the latter is significantly less lightweight as a test.
