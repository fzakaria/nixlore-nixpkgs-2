From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add vilsol, telepresence2: 2.6.4 -> 2.15.1
Date: Mon, 11 Sep 2023 15:37:58 +0000
Message-ID: <254561.c1714134818@nixpkgs.nixlore.dev>
In-Reply-To: <254561@nixpkgs.nixlore.dev>
References: <254561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254561#issuecomment-1714134818
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fair enough. as you can tell, none of this was obvious to me as a reviewer, so I'd like you to do two things:
1. put your reasoning in the commit message for the update
2. set `meta.sourceProvenance = lib.sourceTypes.binaryNativeCode`.

I'd also like to get @mausch's input and maybe somebody else's that actually uses this package.
