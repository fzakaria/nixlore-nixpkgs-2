From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROOT from nixos-unstable fails to build on aarch64-linux (Nix-on-Droid)
Date: Sun, 09 Aug 2020 18:17:51 +0000
Message-ID: <94993.c671084418@nixpkgs.nixlore.dev>
In-Reply-To: <94993@nixpkgs.nixlore.dev>
References: <94993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94993#issuecomment-671084418
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee, poke around https://hydra.nixos.org/build/124088542#tabs-buildinputs, there is a mention of the specific nixpkgs commit that resulted in the last successful cached build. Then [pin nixpkgs](https://nixos.wiki/wiki/FAQ/Pinning_Nixpkgs) in your config and use `root` from there.

There's also 'Actions -> Reproduce locally', though I'm not sure what it does. Still, might be helpful.
