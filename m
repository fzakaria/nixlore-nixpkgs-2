From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimp: fix build on aarch64-darwin
Date: Fri, 30 Sep 2022 15:51:35 +0000
Message-ID: <193680.r1127015309@nixpkgs.nixlore.dev>
In-Reply-To: <193680@nixpkgs.nixlore.dev>
References: <193680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193680#pullrequestreview-1127015309
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how others will feel about completely disabling the scandir tests on aarch64-darwin, but I avoided this approach when I worked around the problem in resholve because it isn't clear to me why they're failing and whether it indicates a "real" problem that needs fixing on aarch64-darwin.

I'll see if maybe someone in the Nix on macOS channel in matrix can poke at this.

Edit: not trying to roadblock the PR--this would probably be better than doing nothing.
