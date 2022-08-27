From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn: fix source fetching
Date: Sat, 27 Aug 2022 01:34:57 +0000
Message-ID: <172786.c1229092579@nixpkgs.nixlore.dev>
In-Reply-To: <172786@nixpkgs.nixlore.dev>
References: <172786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172786#issuecomment-1229092579
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing this @danielfullmer, and apologies for the delay. In the future, feel free to tag @NixOS/cuda-maintainers to bring these PRs to our attention!

I can confirm that this fixes the build for me. I'm confused why we still have both `sha256` and `hash`, but we can save that for a future PR. I'll go ahead and merge.

Thanks again!
