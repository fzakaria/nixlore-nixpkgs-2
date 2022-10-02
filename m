From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable checkMeta by default again
Date: Sun, 02 Oct 2022 12:41:27 +0000
Message-ID: <194058.c1264634611@nixpkgs.nixlore.dev>
In-Reply-To: <194058@nixpkgs.nixlore.dev>
References: <194058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194058#issuecomment-1264634611
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a classic [false dilemma](https://en.wikipedia.org/wiki/False_dilemma) fallacy.

nixpkgs uses the PR workflow for exactly this reason, that we can have checks that we only need to do before merging a change, not every time we run the code.
