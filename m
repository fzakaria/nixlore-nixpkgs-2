From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 5.3.0 -> 5.4.0
Date: Fri, 15 Jul 2022 22:23:07 +0000
Message-ID: <181566.c1185993818@nixpkgs.nixlore.dev>
In-Reply-To: <181566@nixpkgs.nixlore.dev>
References: <181566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181566#issuecomment-1185993818
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 seems to work for me - what error are you seeing?

@ofborg build virtualbox

`nixpkgs-review` happy for me, macos 10.15 & nixos x86_64. Builds, nixos aarch64. `pkgsMusl` and `pkgsCross.aarch64-multiplatform` variants build.

Looking at the release notes, there is a _lot_ in this release. Not that comfortable about the auto-backport...
