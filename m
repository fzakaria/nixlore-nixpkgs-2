From: "utsl42" <utsl42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld.gold crashes or produces broken executables
Date: Sat, 24 Oct 2020 22:32:13 +0000
Message-ID: <101490.c716063884@nixpkgs.nixlore.dev>
In-Reply-To: <101490@nixpkgs.nixlore.dev>
References: <101490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101490#issuecomment-716063884
X-GitHub-Login: utsl42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reproduced the behavior described in https://github.com/NixOS/nixpkgs/issues/49071#issuecomment-433350655

The -fPIE -pie fix works in a VM, but not on bare metal on the same machine.

I have also had it work with no issues on a Docker VM on a Macbook. (nix/nixos image)

I have tested with nixpkgs pinned to the same version across multiple machines. That's not causing it.
