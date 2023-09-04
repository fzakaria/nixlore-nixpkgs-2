From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsNative: init
Date: Mon, 04 Sep 2023 13:03:54 +0000
Message-ID: <253261.c1705239497@nixpkgs.nixlore.dev>
In-Reply-To: <253261@nixpkgs.nixlore.dev>
References: <253261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253261#issuecomment-1705239497
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, if I'm doing build=x86_64-linux and host=aarch64-linux, then pkgsBuildBuild is a package for x86_64-linux, while this adds for aarch64-linux.

I've also tried pkgsHostTarget, pkgsHostHost, and pkgsTargetTarget, and neither works (pkgsHostTarget == pkgs, and pkgsTargetTarget does not exist for bootstrap pkgs).
