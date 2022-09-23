From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.0.4 -> 7.0.5
Date: Fri, 23 Sep 2022 17:31:18 +0000
Message-ID: <192460.c1256476764@nixpkgs.nixlore.dev>
In-Reply-To: <192460@nixpkgs.nixlore.dev>
References: <192460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192460#issuecomment-1256476764
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tests/unit/memefficiency.tcl` does indeed sound like a test that's more useful to upstream than us.

`tests/unit/maxmemory.tcl` looks like it's testing actual functionality though. In the linked issue there are a LOT of random failures, and I think it might be a loaded machine machine issue.

Ultimately if this becomes a significant problem we could enable the tests only in a passthru, but I'd like to avoid that if at all possible, because I've no idea how much people actually run them.
