From: "ethindp" <ethindp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnatboot: 4.1 -> 11.2.0-4
Date: Wed, 13 Jul 2022 06:44:22 +0000
Message-ID: <177579.c1182829709@nixpkgs.nixlore.dev>
In-Reply-To: <177579@nixpkgs.nixlore.dev>
References: <177579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177579#issuecomment-1182829709
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi I'm unsure why you've got those package failures (gnat 6.x and 9.x are explainable -- I'm not going to bother fixing those because I doubt anyone would ever need such an old version of gnat), but coreboot-toolchain.nds32le, ghdl, ghdl-llvm, and yosys-ghdl are confusing and I'll investigate them.
I can't seem to squash the commits; for some reason Git won't allow me to (and I'm not an expert with git rebasing so I might need some help with the command to get it to let me do that). Normally `git rebase -i` lets me do it but it just gives `noop` so... :confused:
