From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gccCrossStageStatic: enable dynamic libraries, rename it
Date: Sat, 15 Jul 2023 07:04:43 +0000
Message-ID: <238154.c1636693260@nixpkgs.nixlore.dev>
In-Reply-To: <238154@nixpkgs.nixlore.dev>
References: <238154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238154#issuecomment-1636693260
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect claims that one of these commits also broke `pkgsCross.m68k.stdenv` in `master`:

> And bisect claims that one of these commits also broke `pkgsCross.s390.stdenv` in master:

Please add these to `tests.cross.sanity` so they are tested for; if there are no tests for something, it is certain to break.

Also, I'm pretty sure none of us can afford S390 hardware.
