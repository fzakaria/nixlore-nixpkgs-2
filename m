From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `s390x-unknown-linux-gnu-stage-static-gcc-12.3.0` on cross compilation
Date: Fri, 18 Aug 2023 07:24:21 +0000
Message-ID: <249746.c1683478993@nixpkgs.nixlore.dev>
In-Reply-To: <249746@nixpkgs.nixlore.dev>
References: <249746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249746#issuecomment-1683478993
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ../../../gcc-12.3.0/libgcc/config/s390/morestack.S:600: Warning: ignoring incorrect section type for .init_array.00000

Probably the same cause as in https://github.com/NixOS/nixpkgs/pull/238154#issuecomment-1635372837
