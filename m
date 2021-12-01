From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] grub2: switch to release tarball & fix cross shebang
Date: Wed, 01 Dec 2021 03:55:27 +0000
Message-ID: <147949.c983261446@nixpkgs.nixlore.dev>
In-Reply-To: <147949@nixpkgs.nixlore.dev>
References: <147949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147949#issuecomment-983261446
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 i applied this to a local checkout of release-21.11 which includes https://github.com/NixOS/nixpkgs/pull/147967
and `nix build ".#nixosTests.installer.separateBoot"` works
