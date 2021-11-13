From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] firefox: use rustc.llvmPackages.stdenv with LLVM bintools, fix deadlock
Date: Sat, 13 Nov 2021 14:52:31 +0000
Message-ID: <145459.c968080568@nixpkgs.nixlore.dev>
In-Reply-To: <145459@nixpkgs.nixlore.dev>
References: <145459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145459#issuecomment-968080568
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's built successfully. I also included a patch from Arch fixing a deadlock. I just ran into it when playing the previous build.
Seems we don't need explicit `gccLib` now.

This comment is sent from the built result.
