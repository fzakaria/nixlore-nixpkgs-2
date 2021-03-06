From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Jumpdrive
Date: Sat, 06 Mar 2021 20:03:52 +0000
Message-ID: <115254.c792043499@nixpkgs.nixlore.dev>
In-Reply-To: <115254@nixpkgs.nixlore.dev>
References: <115254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115254#issuecomment-792043499
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It wouldn't exactly be possible to *package* it. Unless we just copy the prebuilt images. And then there's not much value. We might be able to re-do most of the packaging it does in Nix to make an equivalent build...

But Mobile NixOS has its own [target disk mode](https://github.com/NixOS/mobile-nixos/tree/master/examples/target-disk-mode) system, which for now does pretty much the same thing.

In the future it will have a bit more features. But really none that will be useful for the Pinephone. Still, one step further, the target disk mode features will eventually be rolled-back into the standard recovery.

With that said, I believe it does not work with the Pinephone *yet*. I need to pair with someone to investigate the issue as my Pinephone unit *does not have working USB at all*. (Note: I know about all the expected issues with the Pinephone... My unit has a real abnormal issue.)

Once we have verified working TDM images with Mobile NixOS, we could even get them prebuilt in the NixOS.org Hydra.
