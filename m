From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-22.11] tzdata: 2022g -> 2023a
Date: Fri, 24 Mar 2023 23:50:56 +0000
Message-ID: <222698.r1357575842@nixpkgs.nixlore.dev>
In-Reply-To: <222698@nixpkgs.nixlore.dev>
References: <222698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222698#pullrequestreview-1357575842
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built successfully for:
```
nix-build --no-out-link -A tzdata -A pkgsi686Linux.tzdata -A pkgsCross.mingw32.tzdata -A pkgsCross.mingwW64.tzdata -A pkgsCross.aarch64-multiplatform.tzdata
```

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
