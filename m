From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: 2023a -> 2023b
Date: Fri, 24 Mar 2023 23:46:52 +0000
Message-ID: <222895.r1357573961@nixpkgs.nixlore.dev>
In-Reply-To: <222895@nixpkgs.nixlore.dev>
References: <222895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222895#pullrequestreview-1357573961
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Built successfully for:
```
nix-build -A tzdata -A pkgsi686Linux.tzdata -A pkgsCross.mingw32.tzdata -A pkgsCross.mingwW64.tzdata -A pkgsCross.aarch64-multiplatform.tzdata
```

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
