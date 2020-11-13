From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: update deps needed by upstream
Date: Fri, 13 Nov 2020 08:14:29 +0000
Message-ID: <103461.c726594532@nixpkgs.nixlore.dev>
In-Reply-To: <103461@nixpkgs.nixlore.dev>
References: <103461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103461#issuecomment-726594532
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @GovanifY,

Thanks for the changes. Great to have an upstream maintainer on board :+1: Just two more things that can be fixed with one interactive rebase (`git rebase -i`):

* rename the commit to `pcsx2: unstable-2020-10-10 -> unstable-2020-11-13`, following our contribution guide
* change the order of the commits, you must first be added to the maintainers list, else the first commit leaves a broken nixpkgs tree
