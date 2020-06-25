From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong hash for libpam-fix-build-with-eglibc-2.16.patch
Date: Thu, 25 Jun 2020 06:54:09 +0000
Message-ID: <91434.c649275598@nixpkgs.nixlore.dev>
In-Reply-To: <91434@nixpkgs.nixlore.dev>
References: <91434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91434#issuecomment-649275598
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't reproduce by building builtins.elemAt pkgsMusl.pam.patches 1. How are you executing the build?

This was somewhere deep in our CI (which does not pull from the official nix cache, and instead rebuilds from scratch), while building libc or something similarly deep as part of https://github.com/nh2/static-haskell-nix (which pins `nixpkgs` at 0c96026 – maybe that’s a difference)?

I don’t have the concrete log any more to see the precise derivation that causes this :-/
