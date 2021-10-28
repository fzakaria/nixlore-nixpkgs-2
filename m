From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zynaddsubfx: no loaded instrument on upgrade.
Date: Thu, 28 Oct 2021 23:08:32 +0000
Message-ID: <143324.c954289138@nixpkgs.nixlore.dev>
In-Reply-To: <143324@nixpkgs.nixlore.dev>
References: <143324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143324#issuecomment-954289138
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I upgraded Zynaddsubfx (latest unstable), and was surprised to discover the new amazing interface (whooa)... 

Yeah it's really nice :blush: It was a lot of work to get it built. I'm not sure if any other distro even uses the new Zyn-Fusion interface, because it's not the default UI when building from source.

> and that I had no more loaded instrument (empty bank).

I also noticed this problem before between upgrading & running `nix-collect-garbage`. I tried working on a patch to avoid dumping the default paths into the config, but I never finished it. I'll try looking into it again!
