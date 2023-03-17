From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Fri, 17 Mar 2023 10:02:33 +0000
Message-ID: <221229.c1473579280@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1473579280
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed there's a nixos module for it as well, so it's probably easier to not break it for now.

I fixed the build for ankisyncd. It's a couple versions behind, and updating it won't be easy though (I tried to update  it at first, but it's much more involved. At least I'm not leaving it worse than I found it).

I can split it out as a separate PR if desired since it's a self-contained change.
I verified the ankisyncd binary launched, so I'm optimistic that change is correct.
