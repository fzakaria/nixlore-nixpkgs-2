From: "phirsch" <phirsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM: cross compiled package set using llvm compilers
Date: Wed, 08 Dec 2021 18:11:41 +0000
Message-ID: <121323.c989053317@nixpkgs.nixlore.dev>
In-Reply-To: <121323@nixpkgs.nixlore.dev>
References: <121323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121323#issuecomment-989053317
X-GitHub-Login: phirsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Great to see that much active work around LLVM support! (Somewhat off-topic: I encountered this bug as an aside from originally trying to compile a project with `-fsanitize=memory`, which ideally wants _everything_ down to `glibc` to be compiled this way, and at first I thought that `nix/nixpkgs` would be ideal for this, but quickly ran into problems with the (non-lld) linker not liking any `-f...` flags. Do you think it would be useful/possible to create further 'virtual' package sets/`stdenv`s which automatically instrument code this way?)
