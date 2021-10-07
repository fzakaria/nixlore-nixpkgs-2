From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling Clang_12 for aarch64
Date: Thu, 07 Oct 2021 08:13:18 +0000
Message-ID: <140813.c937559046@nixpkgs.nixlore.dev>
In-Reply-To: <140813@nixpkgs.nixlore.dev>
References: <140813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140813#issuecomment-937559046
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to use clang 12 to compile for aarch64 from your current system, you might instead want `pkgsCross.aarch64-multiplatform.buildPackages.clang_12`. This is already built for cross-trunk so it should be in the cache.
