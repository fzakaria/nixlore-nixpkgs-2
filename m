From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Wed, 03 Nov 2021 19:43:41 +0000
Message-ID: <144197.c959885540@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-959885540
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Breakages on `aarch64-darwin` remain, and I do not have hardware to debug this at all.
> > Tagging in @grahamc, is there any way I can have access to some darwin systems to try working through the remaining issues?
> 
> Isn't `aarch64-darwin` a Tier 4 platform though? Considering that the packages that are failing are not critical I don't think we should spend too much time on it.
> 
> It can be always fixed later in individual PRs.
> 
> I think the eval errors are much more important currently. It does seems that nix 2.4 changed something during path validation. I tried to hack some patches to see if the evaluation would go further however my lack of experience in C++ didn't get too much far.

Yeah, I was talking about eval breakages.
