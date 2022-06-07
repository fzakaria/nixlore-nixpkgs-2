From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/cross: remove now-redundant `file` nativeBuildInput on mingw
Date: Tue, 07 Jun 2022 07:44:26 +0000
Message-ID: <176597.c1148315397@nixpkgs.nixlore.dev>
In-Reply-To: <176597@nixpkgs.nixlore.dev>
References: <176597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176597#issuecomment-1148315397
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.mingwW64.libpng` builds for me with this commit.

However this commit plus `git revert 77883ebe978a7fdafa0ab85fead1c69600b8c24e` also builds, and produces the same number of files in the outdir.  So I am unable to replicate the build failure which originally motivated the addition of the line.

Not sure how to proceed.
