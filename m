From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ModuleBuild: fix cross compilation
Date: Tue, 26 Sep 2023 19:22:50 +0000
Message-ID: <142349.c1736155600@nixpkgs.nixlore.dev>
In-Reply-To: <142349@nixpkgs.nixlore.dev>
References: <142349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142349#issuecomment-1736155600
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.aarch64-multiplatform.perlPackages.ModuleBuild` works here on master(99eb0f3469482c7a26b925e96d2a47914731193e)

Perl module cross was fixed in https://github.com/NixOS/nixpkgs/pull/225640 but some may still need extra fixes

Perhaps you're at a old revision
