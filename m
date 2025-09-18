From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: PCP (Performance Co-Pilot)
Date: Thu, 18 Sep 2025 19:01:09 +0000
Message-ID: <179676.c3309176707@nixpkgs.nixlore.dev>
In-Reply-To: <179676@nixpkgs.nixlore.dev>
References: <179676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179676#issuecomment-3309176707
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. Well if anyone wants it, I have a derivation [here](https://github.com/andre4ik3/nixpkgs/blob/pcp/pkgs/by-name/pc/pcp/package.nix) for PCP 7.0.0. There's a NixOS module in that same branch as well. It builds on Linux and almost builds for Darwin, the only issue yet to be resolved is an issue with the Mach-O headers being too small on Darwin. I am busy working on some other things but maybe after I will clean it up and merge to Nixpkgs.
