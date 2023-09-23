From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-boot: fix cross-compilation
Date: Sat, 23 Sep 2023 03:39:37 +0000
Message-ID: <241958.c1732198759@nixpkgs.nixlore.dev>
In-Reply-To: <241958@nixpkgs.nixlore.dev>
References: <241958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241958#issuecomment-1732198759
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this as I don't think this is necessarily the right approach to just try and support all things u-boot can build in nixpkgs, as there are many tools and dependencies required by board-specific builds. There are surely many other tools in u-boot that don't work yet due to missing dependencies that probably don't need to be added until there is a corresponding `uboot<BoardName>` derivation added.
