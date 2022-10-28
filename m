From: "an-empty-string" <an-empty-string@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflared: 2022.8.2 -> 2022.11.1, add tests and additional platforms
Date: Fri, 28 Oct 2022 15:11:01 +0000
Message-ID: <189787.r1160228782@nixpkgs.nixlore.dev>
In-Reply-To: <189787@nixpkgs.nixlore.dev>
References: <189787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189787#pullrequestreview-1160228782
X-GitHub-Login: an-empty-string
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM from an x86_64-linux perspective - this builds + passes checkPhase fine, and cloudflared works with my usual helper scripts over here. I can't merge anything, but appreciate the PR :)

We are up to 2022.10.3 now, though, so it may be worth bumping the version again. (I'd submit a new PR myself for this, but don't want to have too many open ones related to this package at a time)

Reviewed-by: an-empty-string <an-empty-string@users.noreply.github.com>
