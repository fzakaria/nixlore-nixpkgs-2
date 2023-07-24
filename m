From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.aarch64-multiplatform.gcc13 (and other cross-builds) fail to build due to gcc version mismatch
Date: Mon, 24 Jul 2023 09:50:12 +0000
Message-ID: <244871.c1647583802@nixpkgs.nixlore.dev>
In-Reply-To: <244871@nixpkgs.nixlore.dev>
References: <244871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244871#issuecomment-1647583802
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So apparently we have a bigger problem: there is no way to choose what compiler is used for `pkgsCross.FOO.stdenv.cc.cc`.  Unless I'm totally missing something.

If we had that, the fix for this bug would be to set that equal to the same version of `gcc` that you want to build.
