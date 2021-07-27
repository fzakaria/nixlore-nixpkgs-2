From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] kubernetes: make tests pass by fixing a conntrack-tools dep and a missing dir
Date: Tue, 27 Jul 2021 14:17:52 +0000
Message-ID: <128818.c887552080@nixpkgs.nixlore.dev>
In-Reply-To: <128818@nixpkgs.nixlore.dev>
References: <128818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128818#issuecomment-887552080
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it and it passes.

It also passed for me without this PR in one try I did, but https://github.com/NixOS/nixpkgs/pull/128546#issue-679359795 mentions `fail most of the time (but not always)`, so it probably still makes sense to backport that to reduce CI flakiness.

Merging as it affects tests only.
