From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_openafs:_1.8.8.1_=E2=86=92_1.8.9?=
Date: Sat, 31 Dec 2022 13:25:53 +0000
Message-ID: <206653.r1233355967@nixpkgs.nixlore.dev>
In-Reply-To: <206653@nixpkgs.nixlore.dev>
References: <206653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206653#pullrequestreview-1233355967
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't see much sense in constantly removing and re-introducing `patches = [ ...` lines in the build script. It is a reality, that patching openafs will not go away anytime soon. There is always only a really small time window right after an openafs release in which no patches are required at all. So, for my taste, just leave it and the necessary tooling in the build script to reduce the noise between commits.

Anyhow, thanks, and I am fine with both!

Reviewed-by: spacefrogg <spacefrogg@users.noreply.github.com>
