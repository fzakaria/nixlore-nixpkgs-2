From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryfs: 0.10.2 -> 0.11.1
Date: Thu, 23 Dec 2021 18:56:33 +0000
Message-ID: <151886.c1000476600@nixpkgs.nixlore.dev>
In-Reply-To: <151886@nixpkgs.nixlore.dev>
References: <151886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151886#issuecomment-1000476600
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should've mentioned this, but the check phase  can't be enabled for Darwin on Hydra because it requires a full installation of macFUSE. Nixpkgs only includes a compile time stub for libfuse. [Here's ](https://github.com/NixOS/nixpkgs/blob/master/doc/builders/packages/fuse.section.md) a bit of additional context if you're interested.

With Darwin, the check phase for FUSE packages needs to be run locally.
