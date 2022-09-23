From: "fanquake" <fanquake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitcoin: broken on aarch64-darwin
Date: Fri, 23 Sep 2022 10:16:03 +0000
Message-ID: <179474.c1256032372@nixpkgs.nixlore.dev>
In-Reply-To: <179474@nixpkgs.nixlore.dev>
References: <179474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179474#issuecomment-1256032372
X-GitHub-Login: fanquake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but it would be much better to understand the underlying issue and fix that instead

I can see two PRs disabling hardening features, #179795 and #183951, but neither have an explanation of the problem, or why turning off hardening features was the best / correct fix? Can you explain further? 

I see the workarounds are still present: https://github.com/NixOS/nixpkgs/blob/866431777b6c766cea0db7aad347824d3816be68/pkgs/applications/blockchains/bitcoin/default.nix#L79 and It would be great to know why this is necessary for Nix. These hardening features work fine for native builds, and are used in our release binaries.
