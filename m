From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch: 1.9.2 -> 1.9.13.2
Date: Fri, 19 Nov 2021 19:54:19 +0000
Message-ID: <146577.c974380718@nixpkgs.nixlore.dev>
In-Reply-To: <146577@nixpkgs.nixlore.dev>
References: <146577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146577#issuecomment-974380718
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened and issue with RetroArch to see if we can solve this with some changes in upstream: https://github.com/libretro/RetroArch/issues/13251

For now, I think the approach from this PR is good enough (the issue already happens in `master` anyway) and this will at least bring us to the current upstream release.

We can discuss this in #146402 if we should create a `programs.retroarch` module or some other approach later.
