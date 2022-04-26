From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.lxd.aarch64-linux fails on hydra
Date: Tue, 26 Apr 2022 10:22:25 +0000
Message-ID: <170395.c1109621052@nixpkgs.nixlore.dev>
In-Reply-To: <170395@nixpkgs.nixlore.dev>
References: <170395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170395#issuecomment-1109621052
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe instead of keeping hard-coded URL to x86-64's Alpine [in here](https://github.com/NixOS/nixpkgs/blob/d12430a3e79a869a7b0c20d36353d621aa4fa0ec/nixos/tests/lxd.nix#L4) we could build something dynamically? (this way the test would automatically work on all architectures)

Hmm that is a cool idea. Though OTOH it is currently nice that when this test fails it is clear it is a problem with running the image, and not with creating it. 

Did you get that alpine/3.12/rootfs.tar.xz from somewhere or did you create it? Is it the 'mini root fs' from https://alpinelinux.org/downloads/ ?
