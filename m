From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Fri, 15 Jan 2021 17:02:45 +0000
Message-ID: <105709.c761062184@nixpkgs.nixlore.dev>
In-Reply-To: <105709@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#issuecomment-761062184
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @CajuM After sleeping on things I first want to say, I hope I didn't sound too negative! It's not that prjxray/symbiflow aren't useful, it just seems that this is... a lot of additions to support it, when it's not clear it's fully "done" yet in the same vein as the other *flows, and of the same general quality. I kind of got bit by this before on my own honestly: the initial version of ECP5 support in NextPNR for Nixpkgs was... quite a gross hack (that required multiple rebuilds, sigh) and only got reworked a lot later. I kind of wish I had just added it later on when it was more ready. I definitely have broke my own rules, so I understand the motivation here.
> 
> That said, I might have a better idea. One thing I've wanted to try for a while is to use Nix to provide (& produce docker images of) a set of stable EDA tools for users. Essentially, think of **[@yosyshq/fpga-toolchain](https://github.com/YosysHQ/fpga-toolchain)**, but built with Nix, and offering many more packages, and docker tools for non Nix users. We can combine some of the tools from upstream Nixpkgs with our own expressions to build all of them.
> 
> Something like _that_ might be a better place for e.g. XRay packages to start with, and also a better testing ground for things like e.g. ASIC (GDSII flow) packages, and we could work together to collect them all. I think it would also be better place to put it than NUR, since it's more focused (e.g. we would use pinned nixpkgs snapshots to ensure quality) and could test it easily with GitHub, etc. Does an idea like this sound interesting?

@thoughtpolice it sounds like a great idea. My time will be limited in the following months, though. Nonetheless I am interested in contributing.
