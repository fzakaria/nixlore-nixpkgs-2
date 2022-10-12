From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk* build requires lots of RAM
Date: Wed, 12 Oct 2022 17:21:21 +0000
Message-ID: <195522.c1276500705@nixpkgs.nixlore.dev>
In-Reply-To: <195522@nixpkgs.nixlore.dev>
References: <195522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195522#issuecomment-1276500705
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, I wonder if my laptop just isn't strong enough to build it or something. 

not enough ram, use [zram](https://search.nixos.org/options?query=zram&channel=unstable)

> But that makes me wonder why it's not being built by Hydra either - there are successful aarch64 builds, but the x86_64 ones just show as "scheduled" o.O

x86_64 builders are backed up so switch to a older revision of the unstable channel https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-status
