From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.0.0 -> 6.1.0
Date: Wed, 01 Sep 2021 10:53:18 +0000
Message-ID: <135877.c910166782@nixpkgs.nixlore.dev>
In-Reply-To: <135877@nixpkgs.nixlore.dev>
References: <135877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135877#issuecomment-910166782
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi folks: in case you find it relevant to trying to get this update done, I now have qemu 6.1.0 + Alex Graf's `-accel hvf` patches working on aarch64-darwin packaged as a nix flake at https://github.com/mstone/qemu-m1 using @thefloweringash's unreleased `entitlements` sigtool branch.

Happy to answer to questions as needed in case I can help with the caveat that I too know only a *tiny* tiny fraction of how all these pieces fit together.
