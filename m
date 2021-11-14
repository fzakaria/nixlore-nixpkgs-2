From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken kernels cannot be "unbroken" with overlays.
Date: Sun, 14 Nov 2021 01:31:40 +0000
Message-ID: <145307.c968186633@nixpkgs.nixlore.dev>
In-Reply-To: <145307@nixpkgs.nixlore.dev>
References: <145307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145307#issuecomment-968186633
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like an override to `linux_testing_bcachefs` in overlays aren't working at all, I've been banging my head against a wall wondering why my patches are being ignored.

And because the kernel version is hard coded (no way to "force" my package with boot.kernelPackage) I'm stuck with an unusable system until the latest bcachefs is merged upstream.

@Artturin

Can someone try overriding the version string of their kernel in an overlay and see if nixos-rebuild actually bothers to change it or starts a rebuild with the old version?
