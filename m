From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghc 9.2 overrides
Date: Thu, 10 Mar 2022 15:12:36 +0000
Message-ID: <163560.c1064167383@nixpkgs.nixlore.dev>
In-Reply-To: <163560@nixpkgs.nixlore.dev>
References: <163560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163560#issuecomment-1064167383
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn

> Is there a reason that you didn‘t open an upstream pull request for protolude?

I was hesitant to do so because I didn't understand their "exports" tool. A similar PR has been merged though, so it's probably ok.

Regarding the patch file: for reliability, it's better not to create fixed-output derivations that depend on resources that may vanish, such as unmerged PRs and unmerged commits, so I'm keeping the copied file instead of changing to `fetchpatch`.
