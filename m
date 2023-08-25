From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.0.4 -> 8.1.0
Date: Fri, 25 Aug 2023 00:51:40 +0000
Message-ID: <251154.c1692601121@nixpkgs.nixlore.dev>
In-Reply-To: <251154@nixpkgs.nixlore.dev>
References: <251154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251154#issuecomment-1692601121
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` reveals no new failures on macos 10.15. Only virtualbox failing on nixos x86_64.

Tests only show the usual failures on macos 10.15, no failures on nixos x86_64 or `pkgsi686Linux` variant.

`pkgsCross.aarch64-multiplatform` variant builds.
