From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2021-10-15
Date: Tue, 26 Oct 2021 21:17:48 +0000
Message-ID: <141684.c952334452@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684#issuecomment-952334452
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With @dasJ's help I bisected the jx segfault to https://github.com/coreutils/coreutils/commit/a6eaee501f6ec0c152abe88640203a64c390993e. We also noticed this suspicious post-release fixup: https://github.com/coreutils/coreutils/commit/61c81ffaacb0194dec31297bc1aa51be72315858 And this similar ZFS issue: https://github.com/openzfs/zfs/issues/11900
