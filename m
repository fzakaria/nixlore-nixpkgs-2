From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: support cross-compilation
Date: Thu, 28 Apr 2022 23:16:52 +0000
Message-ID: <148618.c1112738512@nixpkgs.nixlore.dev>
In-Reply-To: <148618@nixpkgs.nixlore.dev>
References: <148618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148618#issuecomment-1112738512
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds for me too. The above was an issue with my builder.

(Resolved)
@piegamesde, @Mindavi didn't you have trouble cross-compiling `harfbuzz` without disabling the docs (i.e. https://github.com/NixOS/nixpkgs/pull/170826)?

Also:
```
$ uname -m
ppc64le
$ nix-build . -A pkgsCross.aarch64-multiplatform.gtk3
/nix/store/5z6kr9xz8z7p3g5ykq551aip0ivnlv8s-gtk+3-aarch64-unknown-linux-gnu-3.24.33
```
Excellent, my dream of using my huge powerpc64le machine to do mass-rebuilds of my slow fanless laptop draws nearer...

I really hope this PR gets merged.
