From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourse NixOS test keeps restarting discourse
Date: Thu, 23 Sep 2021 12:19:49 +0000
Message-ID: <138844.c925758020@nixpkgs.nixlore.dev>
In-Reply-To: <138844@nixpkgs.nixlore.dev>
References: <138844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138844#issuecomment-925758020
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was running in the usual Qemu VM generated with `nixos-rebuild build-vm`, with a bit of tweaking to use more memory and 4 cores. I happen to still have the [configuration](https://maxwell.ydns.eu/~rnhmjoj/discourse-demo.nix) for it, if you want to try. The host itself was running on a x86_64 machine with KVM, 4 cores and 8G RAM and no swap.
