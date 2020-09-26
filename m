From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Sat, 26 Sep 2020 13:36:44 +0000
Message-ID: <91674.c699496745@nixpkgs.nixlore.dev>
In-Reply-To: <91674@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#issuecomment-699496745
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I'll submit the patch. I was trying to remove `ZynFusionDir` by wrapping `$out/bin/zynaddsubfx` with zest in the PATH, but it doesn't seem to properly find the zest executable, so I'll just leave it in.

EDIT: Oh right, it's because it looks for `zyn-fusion` instead of `zest` when not using `ZynFusionDir`. I'll try again.
