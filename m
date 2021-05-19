From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] haskell: update package set
Date: Wed, 19 May 2021 02:00:42 +0000
Message-ID: <122719.c843686941@nixpkgs.nixlore.dev>
In-Reply-To: <122719@nixpkgs.nixlore.dev>
References: <122719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122719#issuecomment-843686941
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've merged `haskell-updates` into `master`.  Thanks to everyone that fixed things over the past week or so.  Special thanks to @sternenseemann for fixing a bunch of the aarch64 and darwin builds.  For the first time, we have over *20,000* Haskell-related packages building (over x86_64-linux, aarch64-linux, and darwin)!

------------------------------------------------------

@jonringer Just FYI for 21.05, this will be the last time `haskell-updates` is merged into `master` before the branch-off.  Any Haskell-related problems should be fixed directly on the `release-21.05` branch moving forward.

We still have about 250 failing packages, all of which are either on darwin or aarch64-linux.  All of our x86_64-linux packages are either correctly marked broken, or can be built successfully.
