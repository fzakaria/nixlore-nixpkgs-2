From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyperscan: init at 0.2.2
Date: Wed, 17 May 2023 04:52:02 +0000
Message-ID: <232314.c1550729450@nixpkgs.nixlore.dev>
In-Reply-To: <232314@nixpkgs.nixlore.dev>
References: <232314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232314#issuecomment-1550729450
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 

It should work on x86_64 and aarch64 as well, both on Linux and Darwin. I'd be happy to be maintainers of these packages.
I also have a derivation somewhere for vectorscan. I had a hard time getting it linked properly. If pyperscan's test passes, than it works.

There is an SVE (akin to AVX on ARM) related build option we could enable. I'll check it later .
