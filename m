From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] glibc: 2.35-224 -> 2.37-8
Date: Wed, 29 Mar 2023 07:48:29 +0000
Message-ID: <188492.c1488103002@nixpkgs.nixlore.dev>
In-Reply-To: <188492@nixpkgs.nixlore.dev>
References: <188492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188492#issuecomment-1488103002
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering that many other distros do this too I figured it's OK for us to do the same, I simply re-used the patch from ArchLinux (which is basically the reversed form of the commit that was bisected in the valve/proton thread linked above).

> Long-term prospects don't seem great to me, as any "patch" causes some maintenance burden and older games surely aren't expected to get updates to fix this on their side.

Agreed. For now I think it's OK and we'll see what others do that have the same burden.

> Latest staging isn't generally a great base for looking at regressions on Hydra, because you're mixing staging's regressions (often not yet known at that point) with the PR's regressions.

I got quite far yesterday, though. But yeah, since the window before the freeze is slowly closing, I guess I'll rebase it onto the common base of staging & staging-next and trigger an eval on hno after that.
