From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: 0.10.0 -> 0.12.1
Date: Sat, 20 Mar 2021 14:39:40 +0000
Message-ID: <116017.c803364777@nixpkgs.nixlore.dev>
In-Reply-To: <116017@nixpkgs.nixlore.dev>
References: <116017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116017#issuecomment-803364777
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there's a way to enable unstable Rust features in `master`, then it might be possible (again, this is due to the Rust 1.50 requirement, which I suspect is part of the reason 0.12 took so long to release in the first place.) But I couldn't find any cases of anyone doing this, so I came to the conclusion it might even involve a global rebuild of all Rust packages to do so. But at that point just putting it in staging is probably just as good.

I can't give a good prediction on when staging will be merged into master. It seems like `staging-next` was merged last week, so it might be possible to do an incremental merge with just a few updates including vector, but I'd have to look over the exact diff to be sure.
