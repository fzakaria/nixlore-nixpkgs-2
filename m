From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Fri, 20 Aug 2021 10:05:59 +0000
Message-ID: <126713.c902584809@nixpkgs.nixlore.dev>
In-Reply-To: <126713@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#issuecomment-902584809
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blaggacao I took the liberty to push two small fixes for issues I encountered (`nixos-build-vms` didn't evaluate, no QEMU display was shown when interactively starting a VM), I hope that's OK :) 

The functionality seems OK now (if you want to test it on your own in the future, you can also do `NIX_PATH=nixpkgs=$(pwd) nixos-build-vms vm.nix && ./result/bin/nixos-run-vms` in your nixpkgs checkout, `nixos-build-vms` will automatically select the correct `build-vms.nix` then).

I haven't taken a closer look at the rest of the changes, I'd prefer to leave that to e.g. @tfc since they IIRC wrote most of this initially. If the VM tests and the review passes, this should be good to go IMHO.
