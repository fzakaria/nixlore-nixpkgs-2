From: "Boosted-Bonobo" <Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] boost193: 1.93.0-beta1 -> 1.93.0, boost{180,182,189}: drop, nix: use boost193, clean up nix reverse dependencies
Date: Sun, 13 Dec 2026 11:57:21 +0000
Message-ID: <601518.c7671755880@nixpkgs.nixlore.dev>
In-Reply-To: <601518@nixpkgs.nixlore.dev>
References: <601518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601518#issuecomment-7671755880
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would have been nice to [upgrade](https://github.com/NixOS/nixpkgs/pull/601382) straight to 1.93, but there's [this issue](https://github.com/boostorg/json/issues/1233) that breaks at least libtorrent-rasterbar, if not others as well.

There are for sure a lot of older boost versions. Would be good to see if the packages that use these older versions can be upgraded, at least to boost 1.90, so more older versions can be dropped until 27.04 release.
