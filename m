From: "kindrowboat" <kindrowboat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: console.font reset to default font at end of boot
Date: Fri, 03 Mar 2023 03:22:22 +0000
Message-ID: <219239.c1452901482@nixpkgs.nixlore.dev>
In-Reply-To: <219239@nixpkgs.nixlore.dev>
References: <219239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219239#issuecomment-1452901482
X-GitHub-Login: kindrowboat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What video driver do you use

I'm setting `"i915.enable_psr=0"`. I'm not sure which driver that ends up loading.

> Also are you using default stage-1 or experimental systemd-stage-1?

I _think_ I'm using the default stage-1. I haven't enabled the experimental systemd-stage-1.

> Are you using the https://github.com/NixOS/nixos-hardware module for your framework laptop?

I'm not but, I am borrowing inspiration from it. My config can be seen here: https://git.kindrobot.ca/kindrobot/nix-config/src/commit/cc3dfadcfc9ead39e81def71e9efbdda5f0254c1/box/framework2.nix

> Yeah I think you don't have i915 in the initrd

Ah, OK. I'll try switching `"i915.enable_psr=0"` to `"i915.enable_psr=1"` and see if that makes a difference.
