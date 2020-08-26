From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.buildRustPackage: Allow fetching `Cargo.lock` from a different URL
Date: Wed, 26 Aug 2020 19:13:25 +0000
Message-ID: <95331.c681071323@nixpkgs.nixlore.dev>
In-Reply-To: <95331@nixpkgs.nixlore.dev>
References: <95331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95331#issuecomment-681071323
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there aren't many packages that need to fetch a Cargo.lock file (I'm only aware of three so far but there should be at least a few more) then we can always just close this issue. Feel free to close it if you assume that this is the case ;)

IIRC it's ~10-20 Rust packages out of 220+ packages, and decreasing over time since upstream cargo manual recommends including a working cargo.lock in git as best practice, so maintainers slowly seem to be adding them.  Not opposed to this idea in principle, but inclined to take a "wait and see" approach, since the status quo run cmd method works decently well-ish and is reasonably simple to understand.
