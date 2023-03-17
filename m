From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Fri, 17 Mar 2023 18:34:40 +0000
Message-ID: <209870.c1474251845@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1474251845
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do the release jobsets include cross compilers? Have those been tested?

My own local builds have been rebased on this PR for the past month, and I do extensive cross-compilation:

- my routers are 100% cross compiled `build=powerpc64le` / `host=mips64el`
- my laptop is almost entirely cross compiled `build=x86_64` / `host=aarch64`

If you have any suggestions for further cross tests let me know, especially if the `buildPlatform` is `x86_64-linux` since I have plenty of those now.
