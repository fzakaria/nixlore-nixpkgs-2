From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Tue, 12 Apr 2022 02:09:35 +0000
Message-ID: <168213.c1095830907@nixpkgs.nixlore.dev>
In-Reply-To: <168213@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#issuecomment-1095830907
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To clarify, you mean `ghc922`, right? `gh921` was removed a few weeks ago on `master`.

No, it was actually `ghc921`.  My personal fork of nixpkgs (which now supplies the userspace for most of my machines) is based off of `462ebd02ea333a997aff8c787651d9c7a2bcc707` which is now a month old.  I will rebase sometime this week.

The main motivation for the torrential flood of PRs I've submitted the last two months was to cut down the number of patches I carry in order to be able to rebase weekly, but I'm still not quite there...
