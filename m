From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 01 Mar 2023 08:17:59 +0000
Message-ID: <217585.c1449538139@nixpkgs.nixlore.dev>
In-Reply-To: <217585@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#issuecomment-1449538139
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > They are identical to `i686-linux`, but they don't imply that you run it on a `i686-linux` system
> 
> @trofi what are you suggesting here?
> 
> Should i build `pkgsi686Linux.tbb` instead of `tbb --system i686-linux` when testing if a package builds on i686-linux? What advantage does that have? (i'm on x86_64-linux)

Yeah, I suggest only testing `pkgsi686Linux.tbb` and `pkgsi686Linux.tbb_2021_8` unless you really want to get `i686-linux` into a better shape.
