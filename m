From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [20.09] Staging next
Date: Sun, 15 Nov 2020 21:00:28 +0000
Message-ID: <102662.c727635982@nixpkgs.nixlore.dev>
In-Reply-To: <102662@nixpkgs.nixlore.dev>
References: <102662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102662#issuecomment-727635982
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we squash any commits?
> `tzdata` was applied/reverted/applied. Thunderbird timeout was applied/reverted. `postgresql: Fix timetz test failure` 2× can be squashed into one.

If it already exists on one of the main NixOS/Nixpkgs branches (master, staging*, staging-next, release-*), I would avoid force-pushing at all. Ideally those commits and reverts should have been better tested before merging
