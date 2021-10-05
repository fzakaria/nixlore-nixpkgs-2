From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ponyc: 0.42.0 -> 0.44.0, pony-corral: 0.5.3 -> 0.5.4, pony-stable: removal
Date: Tue, 05 Oct 2021 13:46:54 +0000
Message-ID: <140189.c934431074@nixpkgs.nixlore.dev>
In-Reply-To: <140189@nixpkgs.nixlore.dev>
References: <140189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140189#issuecomment-934431074
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 140189` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 2 packages failed to build:
> 
>     * pony-corral
>     * pony-stable

pony-stable has been deprecated for a while (pony-corral is the replacement).
pony-corral absolutely should build.

Question - they're different entries in top-level but live in the same nixpkgs directory and should always be in sync.  Is it appropriate to remove pony-stable and update pony-corral in the same PR?

I always thought they were meant to be separate processes?
