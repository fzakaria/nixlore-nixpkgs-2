From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.numpyro: 0.11.0 -> 0.12.1
Date: Sat, 19 Aug 2023 23:08:21 +0000
Message-ID: <246761.rc1299277626@nixpkgs.nixlore.dev>
In-Reply-To: <246761.patch.e2dc22802f4c@nixpkgs.nixlore.dev>
References: <246761@nixpkgs.nixlore.dev> <246761.patch.e2dc22802f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246761#discussion_r1299277626
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/funsor/patch-makefile-for-tests.patch b/pkgs/development/python-modules/funsor/patch-makefile-for-tests.patch

I prefer using `substituteInPlace` in `postPatch` instead of patch files where possible since patch files tend to be more frustrating to modify when updating the package in the future, eg. upstream modifies the Makefile. But it's not a critical choice one way or the other
