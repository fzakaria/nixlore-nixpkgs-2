From: "PhilTaken" <PhilTaken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: innernet (open-source, Rust, tailscale-alternative)
Date: Sun, 08 Aug 2021 19:12:56 +0000
Message-ID: <118005.c894842286@nixpkgs.nixlore.dev>
In-Reply-To: <118005@nixpkgs.nixlore.dev>
References: <118005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118005#issuecomment-894842286
X-GitHub-Login: PhilTaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a revised version of the above nixos module everything works properly now. 

I could make a PR at this point but I'd like to add declarative network configuration to this such that all the CIDRs and peers could be defined/added declaratively instead of being added imperatively.

if anybody wants to use my module at this point you can find the latest version [here](https://github.com/PhilTaken/nixpkgs/blob/innernet-module/nixos/modules/services/networking/innernet.nix).
You will just have to add all the cidrs and peers by hand using the command line interface.
