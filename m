From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd-confinement: Fix with services using restrictive UMasks
Date: Tue, 11 Jan 2022 22:22:20 +0000
Message-ID: <147639.c1010411247@nixpkgs.nixlore.dev>
In-Reply-To: <147639@nixpkgs.nixlore.dev>
References: <147639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147639#issuecomment-1010411247
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aaand the backport PR has just been merged...! systemd-stable v249.8 has been released with it.
(Note there also is 250.2 since then, which also has the fix, not sure which version we want? but nixpkgs master is still at 249.7)

@aszlig since you added a test I'll let you bump systemd version?
