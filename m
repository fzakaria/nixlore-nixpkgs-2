From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "python3: splice python within python3Packages.callPackage""
Date: Sat, 05 Aug 2023 21:32:37 +0000
Message-ID: <247245.r1564019304@nixpkgs.nixlore.dev>
In-Reply-To: <247245@nixpkgs.nixlore.dev>
References: <247245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247245#pullrequestreview-1564019304
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built (all but chromium+qutebrowser, which are still building) on:
- [x] `x86_64-linux` workstation packageset
- [x] `powerpc64le-linux` workstation packageset
- [x] `aarch64-linux` laptop packageset (cross from `x86_64-linux`)
- [x] `mips64el-linux` mixed `n32`/`64` router packageset (cross from `x86_64-linux`)

I'm still not sure what caused the build failures I saw before.  I had a very slightly different version of #212795 in my local tree (which is 112 commits diverged from `master`); maybe it was that.

Reviewed-by: ghost <ghost@users.noreply.github.com>
